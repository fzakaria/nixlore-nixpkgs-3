From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixuser: declarative user environments
Date: Tue, 15 Dec 2015 15:24:10 +0000
Message-ID: <9250.c164797166@nixpkgs.nixlore.dev>
In-Reply-To: <9250@nixpkgs.nixlore.dev>
References: <9250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9250#issuecomment-164797166
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some comments:
- Yeah, please unify the duplicated files (especially the systemd stuff).
- This PR introduces several NixUP-specific files in the root directory, such as `Makefile`, `NIXUP_README.md`, `configuration_nixup.nix` and `profile.nix`. These should be moved into `nixup/`.
- Using a Makefile for purely imperative actions seems weird to me. IMHO it's best to get rid of that Makefile. If it's just to help people set up a container for testing, it's better to be explicit in the docs (e.g. just tell people to run `nixos-container start nixup` etc.).
- It might be possible to unify `nixup-resources.sh` with `nixos/modules/system/etc/setup-etc.pl` since they appear to serve a similar purpose. The latter has the advantage of being written in a sane language where you don't have to worry about what `rm -rf $BLA` will do when $BLA contains whitespace, etc. It already looks like `user.resourceFiles` has the same type as `environment.etc`.
- Maybe rename `user.resourceFiles` to `user.files` or something like that? 
- I don't get the name `imperativeNix`, since it apparently manages a declarative configuration. `nix-env -i` == imperative, `user.packages` == declarative, and `imperativeNix` is just a tool for editing the latter.
- `nix-package install` => `nixup add-package` or something like that, etc.
