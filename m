From: "Merded" <Merded@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] wiki-js_3: init at 3.6.1
Date: Sat, 05 Dec 2026 20:44:37 +0000
Message-ID: <593662.rc4813236009@nixpkgs.nixlore.dev>
In-Reply-To: <593662.rc4800156451@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev> <593662.rc4800156451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662#discussion_r4813236009
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205204437.WbIRySs-U7Rd1V_4w9Ow-gHr8yKir1vB9p7CNr8oBak@z>

> diff --git a/nixos/modules/services/web-apps/wiki-js.nix b/nixos/modules/services/web-apps/wiki-js.nix
> @@ -18,6 +40,10 @@ in
>    options.services.wiki-js = {
>      enable = mkEnableOption "wiki-js";
>  
> +    package = mkPackageOption pkgs "wiki-js" {
> +      default = "wiki-js_3";

I don't think that it will be intuitive for users doing new installations to choose between v2 and v3. Maybe some kind of warning can be added instead
