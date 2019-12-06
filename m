From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add trilium server and module
Date: Fri, 06 Dec 2019 11:56:24 +0000
Message-ID: <75047.rc354798348@nixpkgs.nixlore.dev>
In-Reply-To: <75047.rc354613398@nixpkgs.nixlore.dev>
References: <75047@nixpkgs.nixlore.dev> <75047.rc354613398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75047#discussion_r354798348
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/trilium.nix b/nixos/modules/services/web-apps/trilium.nix
> @@ -0,0 +1,102 @@
> [...]
> +  cfg = config.services.trilium-server;
> +in
> +{
> +
> +  options.services.trilium-server = with lib; {
> +    enable = mkEnableOption "trilium-server";
> +
> +    dataDir = mkOption {

> I have also suggested databases have a `socket` option, but `readOnly`.

I would be very much in favor of this!
