From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcash: 1.0.13 -> 2.1.0-1
Date: Wed, 13 Nov 2019 16:48:05 +0000
Message-ID: <73353.rc345874254@nixpkgs.nixlore.dev>
In-Reply-To: <73353.patch.cc1568dbede7@nixpkgs.nixlore.dev>
References: <73353@nixpkgs.nixlore.dev> <73353.patch.cc1568dbede7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73353#discussion_r345874254
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/zcash/default.nix b/pkgs/applications/blockchains/zcash/default.nix
> @@ -1,37 +1,30 @@
> [...]
>  let librustzcash = callPackage ./librustzcash {};
>  in
>  with stdenv.lib;
>  stdenv.mkDerivation rec {
>  
> -  name = "zcash" + (toString (optional (!withGui) "d")) + "-" + version;
> -  version = "1.0.13";
> +  name = "zcash-${version}";

Replace with `pname = "zcash";`
