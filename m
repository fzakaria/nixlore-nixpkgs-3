From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arangodb: Add arangodb as a NixOS service
Date: Sun, 19 May 2019 20:02:29 +0000
Message-ID: <40167.rc285395498@nixpkgs.nixlore.dev>
In-Reply-To: <40167.patch.29c020286a90@nixpkgs.nixlore.dev>
References: <40167@nixpkgs.nixlore.dev> <40167.patch.29c020286a90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40167#discussion_r285395498
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/arangodb.nix b/nixos/modules/services/databases/arangodb.nix
> @@ -0,0 +1,64 @@
> [...]
> +  options = {
> +    services.arangodb = {
> +      enable = mkEnableOption "ArangoDB server";
> +
> +      dataDir = mkOption {
> +        type = types.path;
> +        example = "/var/db/arangodb";
> +        default = "/var/db/arangodb";

Having both `example` and `default` on the same value seems redundant. I think `example` should just be omitted in this case.
