From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/virtualisation/gcp:_Use_lib/make-disk-ima?= =?utf-8?q?ge_for_building_Google=E2=80=A6?=
Date: Mon, 27 Feb 2017 11:24:34 +0000
Message-ID: <23233.rc103185826@nixpkgs.nixlore.dev>
In-Reply-To: <23233.rc103183483@nixpkgs.nixlore.dev>
References: <23233@nixpkgs.nixlore.dev> <23233.rc103183483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23233#discussion_r103185826
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/google-compute-image.nix b/nixos/modules/virtualisation/google-compute-image.nix
> @@ -1,100 +1,43 @@
> [...]
> +    diskSize = config.gcp.computeImage.size;
> +    partitioned = true;
> +    installBootLoader = true;
> +    postVM = ''
> +      PATH=$PATH:${pkgs.stdenv.lib.makeBinPath [ pkgs.gnutar pkgs.gzip ]}
> +      pushd $out
> +      mv nixos.img disk.raw
> +      tar -Szcf "${diskImageBase}.tar.gz" disk.raw

@nlewo Is it supported by Google Compute Engine? It is not really clearly stated, but it looks like only `RAW` images are supported: https://cloud.google.com/compute/docs/images/import-existing-image. The `tar.gz` container is explicitly required, though.

Feel free testing/investigating if `qcow2` images work. If so, I think it should be part of a different PR/commit though, for easier debugging.
