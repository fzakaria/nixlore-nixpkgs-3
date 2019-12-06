From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add trilium server and module
Date: Fri, 06 Dec 2019 11:52:28 +0000
Message-ID: <75047.rc354797019@nixpkgs.nixlore.dev>
In-Reply-To: <75047.rc354613398@nixpkgs.nixlore.dev>
References: <75047@nixpkgs.nixlore.dev> <75047.rc354613398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75047#discussion_r354797019
X-GitHub-Login: aanderse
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

Right. Thanks for reminding me. We continue to respectfully disagree on this topic, but as I'll continue to mention I'm happy to accept modules which include a `dataDir` option.
