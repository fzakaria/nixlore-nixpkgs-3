From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bringing up aarch64 target
Date: Sun, 06 Mar 2016 15:24:32 +0000
Message-ID: <13042.c192913810@nixpkgs.nixlore.dev>
In-Reply-To: <13042@nixpkgs.nixlore.dev>
References: <13042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13042#issuecomment-192913810
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was building on some Android phone running a Fedora chroot. Once the bootstrap tools are in place, there shouldn't be much else to that than compling Nix the old-fashioned (`./configure`, `make` etc.) way to `/usr/local`, and then using e.g. `nix-build -A hello`.

Cross building the bootstrap tarball is just `nix-build pkgs/stdenv/linux/make-bootstrap-tools-cross.nix -A aarch64`, that needs to be either on NixOS or with chroot builds enabled, or it will pick up some impurities from `/lib` etc.
