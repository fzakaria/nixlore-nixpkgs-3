From: "SRGOM" <SRGOM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onedrive: init
Date: Thu, 04 Jun 2020 08:43:59 +0000
Message-ID: <77734.rc435090831@nixpkgs.nixlore.dev>
In-Reply-To: <77734.rc413396490@nixpkgs.nixlore.dev>
References: <77734@nixpkgs.nixlore.dev> <77734.rc413396490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77734#discussion_r435090831
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/onedrive.nix b/nixos/modules/services/networking/onedrive.nix
> @@ -0,0 +1,88 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +
> +    systemd.user.services."onedrive@" = {
> +      description = "Onedrive sync service";
> +
> +      serviceConfig = {
> +        Type = "simple";

Could you explain what you mean by this? I did try exec but looking further there is no `Type=exec`. All types- https://www.freedesktop.org/software/systemd/man/systemd.service.html
