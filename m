From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Various window managers
Date: Thu, 14 May 2020 01:33:38 +0000
Message-ID: <87716.rc424822006@nixpkgs.nixlore.dev>
In-Reply-To: <87716.rc424400106@nixpkgs.nixlore.dev>
References: <87716@nixpkgs.nixlore.dev> <87716.rc424400106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87716#discussion_r424822006
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/lwm.nix b/nixos/modules/services/x11/window-managers/lwm.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +let
> +  cfg = config.services.xserver.windowManager.lwm;
> +in
> +{
> +  ###### interface
> +  options = {
> +    services.xserver.windowManager.lwm.enable = mkEnableOption "lwm";

You may use a string similar to the description meta attribute of the respective package as the argument for `mkEnableOption`, instead of using only the window manager name.
