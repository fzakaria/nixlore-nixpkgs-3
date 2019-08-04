From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Surf display kiosk session
Date: Sun, 04 Aug 2019 11:17:28 +0000
Message-ID: <65860.rc310382404@nixpkgs.nixlore.dev>
In-Reply-To: <65860.patch.792da0c4d4c0@nixpkgs.nixlore.dev>
References: <65860@nixpkgs.nixlore.dev> <65860.patch.792da0c4d4c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65860#discussion_r310382404
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/surf-display.nix b/nixos/modules/services/x11/desktop-managers/surf-display.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +let
> +  cfg = config.services.xserver.desktopManager.surf-display;
> +
> +in {
> +  options = {
> +    services.xserver.desktopManager.surf-display = {
> +      enable = mkEnableOption "Enable surf-display as a kiosk browser session";

"Enable" is redundant text, already included in `mkEnableOption`.
