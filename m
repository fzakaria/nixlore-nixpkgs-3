From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPG_AGENT_INFO and SSH_AUTH_SOCK are not set globally with gnome 3.16 keyring
Date: Wed, 20 May 2015 13:57:50 +0000
Message-ID: <7891.c103896507@nixpkgs.nixlore.dev>
In-Reply-To: <7891@nixpkgs.nixlore.dev>
References: <7891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7891#issuecomment-103896507
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ which gpg-agent
/home/cassou/.nix-profile/bin/gpg-agent
$ realpath /home/cassou/.nix-profile/bin/gpg-agent
/nix/store/ll4lz7ycs2cw9kki09wpxfr670jw0pa8-gnupg-2.0.27/bin/gpg-agent
$ gpg-agent --version
gpg-agent (GnuPG) 2.0.27
libgcrypt 1.6.3
Copyright (C) 2015 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
$ 
```
I have `gnupg` in my system.nix, `openssh.enable=true` in my `configuration.nix`
