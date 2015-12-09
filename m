From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plugin "fancy" in Claws Mail is not working
Date: Wed, 09 Dec 2015 04:15:53 +0000
Message-ID: <10421.c163102431@nixpkgs.nixlore.dev>
In-Reply-To: <10421@nixpkgs.nixlore.dev>
References: <10421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10421#issuecomment-163102431
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and the only things shared_mime_info provides are a bin/ and a share/.

...in addition to the set of things in the environment that could rely on this being very small:

```
[khumba@nixos:~]$ set | grep --color=force -Fe .nix-profile/bin -e .nix-profile/share
INFOPATH=/home/khumba/.nix-profile/info:/home/khumba/.nix-profile/share/info:/nix/var/nix/profiles/default/info:/nix/var/nix/profiles/default/share/info:/run/current-system/sw/info:/run/current-system/sw/share/info
PATH=/home/khumba/bin:/var/setuid-wrappers:/home/khumba/.nix-profile/bin:/home/khumba/.nix-profile/sbin:/home/khumba/.nix-profile/lib/kde4/libexec:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/sbin:/nix/var/nix/profiles/default/lib/kde4/libexec:/run/current-system/sw/bin:/run/current-system/sw/sbin:/run/current-system/sw/lib/kde4/libexec
TERMINFO_DIRS=/home/khumba/.nix-profile/share/terminfo:/nix/var/nix/profiles/default/share/terminfo:/run/current-system/sw/share/terminfo
XDG_DATA_DIRS=/home/khumba/.nix-profile/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share

[khumba@nixos:~/claws.git]$ git grep XDG_DATA
(nada)
```
