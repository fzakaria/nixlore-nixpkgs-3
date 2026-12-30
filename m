From: "syvb" <syvb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdePackages.qcoro: 0.12.0 -> 0.13.0
Date: Wed, 30 Dec 2026 19:25:39 +0000
Message-ID: <609529.rc5102166461@nixpkgs.nixlore.dev>
In-Reply-To: <609529.patch.b3c463748c25@nixpkgs.nixlore.dev>
References: <609529@nixpkgs.nixlore.dev> <609529.patch.b3c463748c25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609529#discussion_r5102166461
X-GitHub-Login: syvb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230192539.YRP4zLLmlPJ8-4I7uO12m3axXw5vwZaKuwp8AVQGdeo@z>

> diff --git a/pkgs/development/libraries/qcoro/default.nix b/pkgs/development/libraries/qcoro/default.nix
> @@ -9,15 +9,17 @@
> [...]
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "qcoro";
> -  version = "0.12.0";
> +  version = "0.13.0";
> +
> +  __structureAttrs = true;

I think this should be `__structuredAttrs` (with a d)?
