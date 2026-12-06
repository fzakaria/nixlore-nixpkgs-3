From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] wiki-js_3: init at 3.6.1
Date: Sun, 06 Dec 2026 15:31:02 +0000
Message-ID: <593662.rc4817440512@nixpkgs.nixlore.dev>
In-Reply-To: <593662.rc4800156451@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev> <593662.rc4800156451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662#discussion_r4817440512
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206153102.RqmwLSAUranPAMGD4b1xWH0VNL-Vv65U_o3zdRFVYjs@z>

> diff --git a/nixos/modules/services/web-apps/wiki-js.nix b/nixos/modules/services/web-apps/wiki-js.nix
> @@ -18,6 +40,10 @@ in
>    options.services.wiki-js = {
>      enable = mkEnableOption "wiki-js";
>  
> +    package = mkPackageOption pkgs "wiki-js" {
> +      default = "wiki-js_3";

I guess it could be made conditional on stateVersion, as much as I hate that.
