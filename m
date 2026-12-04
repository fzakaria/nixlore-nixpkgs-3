From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wiki-js_3: init at 3.6.1
Date: Fri, 04 Dec 2026 13:03:36 +0000
Message-ID: <593662.rc4800156451@nixpkgs.nixlore.dev>
In-Reply-To: <593662.patch.91ab2ab39da0@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev> <593662.patch.91ab2ab39da0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662#discussion_r4800156451
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204130336.R-CE_vFISsse7l33FHX25rkXzcurtlmGG6G_AwdWgTw@z>

> diff --git a/nixos/modules/services/web-apps/wiki-js.nix b/nixos/modules/services/web-apps/wiki-js.nix
> @@ -18,6 +40,10 @@ in
>    options.services.wiki-js = {
>      enable = mkEnableOption "wiki-js";
>  
> +    package = mkPackageOption pkgs "wiki-js" {
> +      default = "wiki-js_3";

I would make the default unset here, so it fails loudly, because upgrading to v3 from v2 requires manual intervention.
