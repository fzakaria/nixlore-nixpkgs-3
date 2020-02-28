From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ipmitool: migrate to openssl 1.1
Date: Fri, 28 Feb 2020 20:19:39 +0000
Message-ID: <80987.rc385903990@nixpkgs.nixlore.dev>
In-Reply-To: <80987.patch.82217553b0e5@nixpkgs.nixlore.dev>
References: <80987@nixpkgs.nixlore.dev> <80987.patch.82217553b0e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80987#discussion_r385903990
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/ipmitool/default.nix b/pkgs/tools/system/ipmitool/default.nix
> @@ -12,19 +12,26 @@ stdenv.mkDerivation {
> [...]
> -    substituteInPlace src/plugins/ipmi_intf.c --replace "s6_addr16" "s6_addr"
> -  '';
> +  patches = [
> +    (fetchpatch {
> +      url = "https://sources.debian.org/data/main/i/ipmitool/1.8.18-6/debian/patches/0120-openssl1.1.patch";
> +      sha256 = "1xvsjxb782lzy72bnqqnsk3r5h4zl3na95s4pqn2qg7cic2mnbfk";
> +    })
> +  ];

Nitpick: this doesn't seem like dynamically generated patch, so I expect `fetchurl` should suffice, but I see no problem with using `fetchpatch` anyway.  EDIT: this referred to the debian one &ndash; GitHub now shows the comment under the other one which **is** dynamically generated.
