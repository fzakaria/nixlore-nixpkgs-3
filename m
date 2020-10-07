From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wshowkeys: init at 2020-03-29
Date: Wed, 07 Oct 2020 19:57:42 +0000
Message-ID: <83687.rc501273339@nixpkgs.nixlore.dev>
In-Reply-To: <83687.patch.7c676c64297b@nixpkgs.nixlore.dev>
References: <83687@nixpkgs.nixlore.dev> <83687.patch.7c676c64297b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83687#discussion_r501273339
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wshowkeys.nix b/nixos/modules/programs/wshowkeys.nix
> @@ -0,0 +1,22 @@
> [...]
> +  meta.maintainers = with maintainers; [ primeos ];
> +
> +  options = {
> +    programs.wshowkeys = {
> +      enable = mkEnableOption ''
> +        wshowkeys (displays keypresses on screen on supported Wayland
> +        compositors). It requires root permissions to read input events, but
> +        these permissions are dropped after startup'';

Does it work without root if you are part of the `input` group?
