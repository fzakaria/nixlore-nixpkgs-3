From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ipmitool: migrate to openssl 1.1
Date: Tue, 25 Feb 2020 23:15:07 +0000
Message-ID: <80987.rc384184657@nixpkgs.nixlore.dev>
In-Reply-To: <80987.patch.82217553b0e5@nixpkgs.nixlore.dev>
References: <80987@nixpkgs.nixlore.dev> <80987.patch.82217553b0e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80987#discussion_r384184657
X-GitHub-Login: flokli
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

Seems this can be dropped entirerly. There's zero occurences of `s6_addr16` in `src/plugins/ipmi_intf.c` as of now, so the `substituteInPlace` is essentially a no-op (which is why I'm always advocating for using proper patches and `substituteAll` on them instead ;-)
