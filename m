From: "Merded" <Merded@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] wiki-js_3: init at 3.6.1
Date: Sun, 06 Dec 2026 19:31:50 +0000
Message-ID: <593662.rc4818431744@nixpkgs.nixlore.dev>
In-Reply-To: <593662.rc4800156451@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev> <593662.rc4800156451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662#discussion_r4818431744
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206193150.JnnzCMDM-9e7TtqIkJGpFm_WlR5hRw9vJo1OP-L5q2E@z>

> diff --git a/nixos/modules/services/web-apps/wiki-js.nix b/nixos/modules/services/web-apps/wiki-js.nix
> @@ -18,6 +40,10 @@ in
>    options.services.wiki-js = {
>      enable = mkEnableOption "wiki-js";
>  
> +    package = mkPackageOption pkgs "wiki-js" {
> +      default = "wiki-js_3";

Made wiki-js_3 default when stateVersion > 27.05, otherwise it throws
