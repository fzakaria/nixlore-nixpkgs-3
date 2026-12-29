From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: disable withRemote by default
Date: Tue, 29 Dec 2026 20:46:51 +0000
Message-ID: <608913.rc5090943950@nixpkgs.nixlore.dev>
In-Reply-To: <608913.patch.f95ad809f0c9@nixpkgs.nixlore.dev>
References: <608913@nixpkgs.nixlore.dev> <608913.patch.f95ad809f0c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608913#discussion_r5090943950
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/journald-upload.nix b/nixos/modules/system/boot/systemd/journald-upload.nix
> @@ -99,6 +99,13 @@ in
>    };
>  
>    config = lib.mkIf cfg.enable {
> +    assertions = [
> +      {
> +        assertion = config.systemd.package.withRemote;
> +        message = "`systemd` package is built without journal remote support. Consider setting `systemd.package = pkgs.systemd.override { withRemote = true; }`";

I was using the phrasing "`services.systemd.option` requires `boot.systemd.package` with withRemote". May be worth writing that first, and including the recommendation after.
