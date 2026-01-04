From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sub-store: init; nixosTests.sub-store: init
Date: Sun, 04 Jan 2026 12:48:18 +0000
Message-ID: <476275.rc2659641264@nixpkgs.nixlore.dev>
In-Reply-To: <476275.patch.5ff5e2c3947f@nixpkgs.nixlore.dev>
References: <476275@nixpkgs.nixlore.dev> <476275.patch.5ff5e2c3947f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476275#discussion_r2659641264
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260104124818.dM9cFVI9OD-BA5E7JDLBKbsBr6TgvIoA00CV2KWRMH4@z>

> diff --git a/nixos/modules/services/web-apps/sub-store.nix b/nixos/modules/services/web-apps/sub-store.nix
> @@ -0,0 +1,144 @@
> [...]
> +
> +    package = lib.mkPackageOption pkgs "sub-store" { };
> +
> +    frontendPackage = lib.mkPackageOption pkgs "sub-store-frontend" { nullable = true; };
> +
> +    host = lib.mkOption {
> +      type = lib.types.str;
> +      default = "::";

`127.0.0.1` might be a better default.
