From: "league" <league@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: findutils locate is installed by default
Date: Wed, 23 Mar 2022 16:13:42 +0000
Message-ID: <53925.c1076524071@nixpkgs.nixlore.dev>
In-Reply-To: <53925@nixpkgs.nixlore.dev>
References: <53925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53925#issuecomment-1076524071
X-GitHub-Login: league
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue of `mlocate` vs `findutils` is still biting me in a particular way. On NixOS, I set:
```
    services.locate = {
      enable = true;
      locate = pkgs.mlocate;
      localuser = null;
    };
    users.groups.mlocate.members = [ "MYNAME" ];
```
and I force `pkgs.mlocate` to override `pkgs.findutils` in `environment.systemPackages`, and that's all good... **except...**

Whenever I enter a `nix-shell` or `nix develop` (and because I use `direnv`, that's fairly often and happens just by changing into particular directories)... it seems that `pkgs.mkShell` drags in its own reference to `findutils` (I guess via `stdenv`) that then overrides `mlocate`. So the effect is:

```
$ cd ~
$ locate whatever
[shows me whatever]
$ cd ~/projects/foo
[activates direnv]
$ locate whatever
locate: locate.c:485: visit_old_format: Assertion `procdata->count >= 0' failed.
[2]    30134 abort (core dumped)
```
(That assertion failure is the symptom that occurs when we're using `findutils` locate to read a database created by `mlocate`.)

I think one avenue to a solution is to use a minimal variant of `mkShell` that doesn't drag in `stdenv`, as described in #147060.
Or I could overlay `findutils` to delete its copy of `locate` and `updatedb` but then (IIUC) I'd have to rebuild much of `stdenv` (and thus the whole world) whenever I update. The binary cache basically would become useless.

As Debian and other distributions have determined, the `locate` and `updatedb` within `findutils` are not part of its core functionality. They're not the parts being used in build scripts everywhere: `stdenv` depending on `findutils` is really for the commands `find` and `xargs`. So I think it makes all the sense in the world for `locate`/`updatedb` to be in a separate package from `find`/`xargs`. IMO, if there's actually a build step out there in some package that relies on having `locate` or `updatedb` in the path, they should specify that dependency explicitly, not get it automatically through `stdenv`.
