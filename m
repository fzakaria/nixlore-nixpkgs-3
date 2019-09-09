From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xterm: Replace by nixos/xsession
Date: Mon, 09 Sep 2019 18:39:09 +0000
Message-ID: <68371.rc322394291@nixpkgs.nixlore.dev>
In-Reply-To: <68371.patch.4e65a658fcac@nixpkgs.nixlore.dev>
References: <68371@nixpkgs.nixlore.dev> <68371.patch.4e65a658fcac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68371#discussion_r322394291
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/xsession.nix b/nixos/modules/services/x11/desktop-managers/xsession.nix
> @@ -0,0 +1,33 @@
> [...]
> +in
> +
> +{
> +  options = {
> +
> +    services.xserver.desktopManager.xsession.enable = mkOption {
> +      type = types.bool;
> +      default = true;

Probably should be conditioned on whether xserver is enabled.
