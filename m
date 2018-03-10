From: "yesbox" <yesbox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmux module broken
Date: Sat, 10 Mar 2018 08:44:46 +0000
Message-ID: <36648.c372014030@nixpkgs.nixlore.dev>
In-Reply-To: <36648@nixpkgs.nixlore.dev>
References: <36648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36648#issuecomment-372014030
X-GitHub-Login: yesbox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS modules are super useful; the options are discoverable, documented, there's one config syntax for everything and users can be given some sane defaults and suggestions in the form of options on common settings they may want to change. They can be browsed on nixos.org by users before even installing.

To me it's a big selling point of NixOS, although I admit, I don't know much about the alternative you describe. Where do I find information about wrappers, how is a user meant to know one exists and does this type of wrapper have a more specific name that is more easily searched for, like "configuration wrapper"?

But back to the real issue.

How are you running tmux? Do you SSH, log on graphically or sudo to another user? You should not have permission to create /run/user/$(id -u), pam_systemd should do it for you, but that doesn't happen if you use su/sudo.
https://github.com/systemd/systemd/issues/7451#issuecomment-346787237

My set-environment has ```export TMUX_TMPDIR="${XDG_RUNTIME_DIR:-"/run/user/\$(id -u)"}"``` as intended and when I SSH to a user or log on graphically /run/user/$(id -u) is created. In this case everything works as expected:
```
$ ls /run/user
1000 1001

$ echo $TMUX_TMPDIR
/run/user/1001

$tmux
<tmux opens>
```
However when using su, it does not.
```
[root@nixos]$ su - user

[user@nixos:~]$ id -u
1000

[user@nixos:~]$ ls /run/user
0

[user@nixos:~]$ echo $TMUX_TMPDIR
/run/user/$(id -u)

[user@nixos:~]$ tmux
can't create socket: No such file or directory
```
Maybe rather the TMUX_TMPDIR envvar being set to XDG_RUNTIME_DIR option should be removed or not be default? As the description of secureSocket says:

> Store tmux socket under /run, which is more secure than /tmp, but as a downside it doesn't survive user logout.

Just how insecure is using /tmp anyway? Is it worth the inconvenience of breaking normal use with su/sudo and having tmux sessions killed due to the deletion of /run/user/$(id -u) when the user session is closed? I'm sure both are the opposite of what users expect as a default from tmux running on Linux.

Using XDG_RUNTIME_DIR has been controversial with tmux developers and security was not cited as a reason even once.
https://github.com/tmux/tmux/issues/142
