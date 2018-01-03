From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: How to install nix in home (on another distribution
Date: Wed, 03 Jan 2018 16:31:45 +0000
Message-ID: <13185.c355057495@nixpkgs.nixlore.dev>
In-Reply-To: <13185@nixpkgs.nixlore.dev>
References: <13185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13185#issuecomment-355057495
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be interested in such instructions. I've tried the following:

1) The link in the OP doesn't exist anymore.

2) There are two suggestions here: https://nixos.wiki/wiki/Nix_Installation_Guide#PRoot
- chroot doesn't work for me because the test command doesn't work
- proot command is apparently incorrect and I have no idea what it should be: https://github.com/proot-me/PRoot/issues/133

3) Found this: https://gist.github.com/mbbx6spp/4f467adb4e0133063fd87e264c6b9f78#file-homedir_install-sh. Proot URL was incorrect, fixed that, then ran `homedir_install.sh`. That ran seemingly successfully but I still can't use it:
```
$ nixrun nix-env
proot error: 'nix-env' not found (root = /, cwd = /home/7/jluttine, $PATH=/home/users/jluttine/bin:/usr/local/bin:/usr/bin:/bin:/usr/local/games:/usr/games)
fatal error: see `proot --help`.
```

So, all these three instructions failed and none of them was official. Could official manual provide instructions on how to install nix in a system where I don't have root access? I don't mind building everything from source, so nix store can be located in home directory. But of course I don't mind using the binary cache either.
