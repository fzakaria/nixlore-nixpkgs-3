From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-compute-image: switch to use the common make-disk-image.nix
Date: Mon, 24 Apr 2017 08:19:59 +0000
Message-ID: <25165.rc112887990@nixpkgs.nixlore.dev>
In-Reply-To: <25165.patch.9fae0f3f38e0@nixpkgs.nixlore.dev>
References: <25165@nixpkgs.nixlore.dev> <25165.patch.9fae0f3f38e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25165#discussion_r112887990
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/google-compute-image.nix b/nixos/modules/virtualisation/google-compute-image.nix
> @@ -2,97 +2,29 @@
> [...]
> -              PATH=$PATH:${pkgs.stdenv.lib.makeBinPath [ pkgs.gnutar pkgs.gzip ]}
> -              pushd $out
> -              mv $diskImageBase disk.raw
> -              tar -Szcf $diskImageBase.tar.gz disk.raw
> -              rm $out/disk.raw
> -              popd
> -            '';
> -          diskImageBase = "nixos-image-${config.system.nixosLabel}-${pkgs.stdenv.system}.raw";

One thing I noticed, is that the image name no longer includes the label and architecture. I don't know though if this is required or wanted somewhere.
