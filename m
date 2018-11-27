From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjpeg: fix for CVE-2018-18088
Date: Tue, 27 Nov 2018 10:22:55 +0000
Message-ID: <51104.rc236599682@nixpkgs.nixlore.dev>
In-Reply-To: <51104.patch.92591280571e@nixpkgs.nixlore.dev>
References: <51104@nixpkgs.nixlore.dev> <51104.patch.92591280571e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51104#discussion_r236599682
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openjpeg/2.x.nix b/pkgs/development/libraries/openjpeg/2.x.nix
> @@ -12,5 +12,10 @@ callPackage ./generic.nix (args // rec {
>        url = "https://github.com/uclouvain/openjpeg/commit/cc3824767bde397fedb8a1ae4786a222ba860c8d.patch";
>        sha256 = "1j5nxmlgyfkxldk2f1ij6h850xw45q3b5brxqa04dxsfsv8cdj5j";
>      })
> +    (fetchpatch {
> +      name = "CVE-2018-18088.patch";
> +      url = "https://github.com/uclouvain/openjpeg/pull/1160.patch";

I'd rather fetch the actual commit to master:
https://github.com/uclouvain/openjpeg/commit/92023cd6c377e0384a7725949b25655d4d94dced.patch
