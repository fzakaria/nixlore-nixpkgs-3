From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Cockpit
Date: Sat, 19 Jun 2021 21:41:34 +0000
Message-ID: <38161.c864467203@nixpkgs.nixlore.dev>
In-Reply-To: <38161@nixpkgs.nixlore.dev>
References: <38161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38161#issuecomment-864467203
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `"--with-systemdunitdir=$(out)/etc/systemd"` is changed to `"--with-systemdunitdir=$(out)/etc/systemd/system"` (in patch below), and `systemd.packages = [ cockpit ];` is added to `configuration.nix`, the units get installed but are not enabled.

The package also has references to `/usr/bin/ssh-add` and `/usr/bin/ssh-agent`, please let me know if you know how best to patch these:
```
craig@pluto ~/c/cockpit-244.1> grep -ri 'usr/bin/ssh' *
configure:  test -z "$ac_cv_path_SSH_ADD" && ac_cv_path_SSH_ADD="/usr/bin/ssh-add"
configure:  test -z "$ac_cv_path_SSH_AGENT" && ac_cv_path_SSH_AGENT="/usr/bin/ssh-agent"
configure.ac:AC_PATH_PROG([SSH_ADD], [ssh-add], [/usr/bin/ssh-add], [$PATH:/usr/local/sbin:/usr/sbin:/sbin])
configure.ac:AC_PATH_PROG([SSH_AGENT], [ssh-agent], [/usr/bin/ssh-agent], [$PATH:/usr/local/bin:/usr/bin:/bin])

craig@pluto ~/c/cockpit-244.1> grep -r 'SSH_' Makefile.in
...
SSH_ADD = @SSH_ADD@
SSH_AGENT = @SSH_AGENT@
...
```

I patched the reference to `/bin/ln`, and replaced `stdenv.lib` with just `lib` due to build warning. Here's what I have, building entirely on what others have contributed to this thread: https://gist.github.com/cyounkins/2c3336b92cecb49f0699f860aee0a007
