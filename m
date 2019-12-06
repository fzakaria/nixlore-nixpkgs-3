From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add trilium server and module
Date: Fri, 06 Dec 2019 11:49:34 +0000
Message-ID: <75047.rc354796042@nixpkgs.nixlore.dev>
In-Reply-To: <75047.rc354613398@nixpkgs.nixlore.dev>
References: <75047@nixpkgs.nixlore.dev> <75047.rc354613398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75047#discussion_r354796042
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

We have already discussed this once on this [PR](https://github.com/NixOS/nixpkgs/pull/60788#issuecomment-491436203).

Bottom line: I like my system to not break because some default changes without me noticing.
If the Postgres socket directory had been a configuration option instead of a magic value, changing it from `/tmp` to `/run/postgres` would not have required a backwards incompatible change with 19.09 because one could just reference it as `${services.porstgres.socketDir}` in depending services.
With data, I think it's vital that this is controllable because backups will just silently continue to run on the old paths without braking, for example. Same is true for mount points, quotas, (sub-) volumes, etc.
