From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] displayManager, windowManager, desktopManager: use extensible option types
Date: Wed, 31 May 2017 21:08:21 +0000
Message-ID: <20271.rc119474367@nixpkgs.nixlore.dev>
In-Reply-To: <20271.patch.d445fcbd9914@nixpkgs.nixlore.dev>
References: <20271@nixpkgs.nixlore.dev> <20271.patch.d445fcbd9914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20271#discussion_r119474367
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/slim.nix b/nixos/modules/services/x11/display-managers/slim.nix
> @@ -126,7 +122,12 @@ in
>  
>    ###### implementation
>  
> -  config = mkIf cfg.enable {
> +  config = mkIf (elem dmcfg.enable [ "slim" "auto" ]) {

It sounds like we do want to have a `services.xserver.displayManager.slim.enabled` (with an extra `d`) internal option, in order to make these abstraction modular.

In this case we want the `auto` display manager to be an alias for enabling the `slim` display manager as a back-end implementation while being added in the same unique list as `slim`.  Having `enabled` option checks would allow us to work-around the uniqueness of the `enum` type.
