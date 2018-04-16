From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitweb: add gitwebTheme option
Date: Mon, 16 Apr 2018 21:55:03 +0000
Message-ID: <38918.rc181897607@nixpkgs.nixlore.dev>
In-Reply-To: <38918.patch.9029ed933c69@nixpkgs.nixlore.dev>
References: <38918@nixpkgs.nixlore.dev> <38918.patch.9029ed933c69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38918#discussion_r181897607
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitweb.nix b/nixos/modules/services/misc/gitweb.nix
> @@ -44,6 +52,18 @@ in
> [...]
> +    };
> +
> +  };
> +
> +  config = mkIf cfg.gitwebTheme {
> +    services.gitweb.package = pkgs.gitweb.override {
> +      gitwebTheme = true;
> +    };

This would not allow overriding the package if using `gitwebTheme`. Please do e.g. `let package = cfg.package.override { ... };`
