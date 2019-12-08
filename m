From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add trilium server and module
Date: Sun, 08 Dec 2019 12:47:01 +0000
Message-ID: <75047.rc355183764@nixpkgs.nixlore.dev>
In-Reply-To: <75047.patch.9f97485399e8@nixpkgs.nixlore.dev>
References: <75047@nixpkgs.nixlore.dev> <75047.patch.9f97485399e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75047#discussion_r355183764
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/trilium.nix b/nixos/modules/services/web-apps/trilium.nix
> @@ -0,0 +1,151 @@
> [...]
> +
> +  options.services.trilium-server = with lib; {
> +    enable = mkEnableOption "trilium-server";
> +
> +    dataDir = mkOption {
> +      type = types.str;
> +      default = "/var/lib/trilium";
> +      example = "/var/lib/trilium";

If `example` is the `default` it is redundant and not required.
