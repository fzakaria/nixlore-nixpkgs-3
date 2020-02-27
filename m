From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ipmitool: migrate to openssl 1.1
Date: Thu, 27 Feb 2020 20:42:14 +0000
Message-ID: <80987.rc385359776@nixpkgs.nixlore.dev>
In-Reply-To: <80987.rc384184657@nixpkgs.nixlore.dev>
References: <80987@nixpkgs.nixlore.dev> <80987.rc384184657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80987#discussion_r385359776
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/ipmitool/default.nix b/pkgs/tools/system/ipmitool/default.nix
> @@ -12,7 +12,14 @@ stdenv.mkDerivation {
> [...]
> +    (fetchpatch {
> +      url = "https://sources.debian.org/data/main/i/ipmitool/1.8.18-6/debian/patches/0120-openssl1.1.patch";
> +      sha256 = "1xvsjxb782lzy72bnqqnsk3r5h4zl3na95s4pqn2qg7cic2mnbfk";
> +    })
> +  ];
> +
> +  postPatch = stdenv.lib.optionalString stdenv.isDarwin ''
>      substituteInPlace src/plugins/ipmi_intf.c --replace "s6_addr16" "s6_addr"

It at least prints a warning when no substitutions happen, though I'd prefer hard errors by default.
