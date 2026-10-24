From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/t3code: init
Date: Sat, 24 Oct 2026 19:12:05 +0000
Message-ID: <566470.rc4368187355@nixpkgs.nixlore.dev>
In-Reply-To: <566470.patch.91daaee623fc@nixpkgs.nixlore.dev>
References: <566470@nixpkgs.nixlore.dev> <566470.patch.91daaee623fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566470#discussion_r4368187355
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261024191205.cZh92FQINml4RjxYYgGdyFbCSxxltw9B69DSSX2zBKE@z>

> diff --git a/nixos/modules/services/web-apps/t3code.nix b/nixos/modules/services/web-apps/t3code.nix
> @@ -0,0 +1,86 @@
> [...]
> +        Do not also run `t3 service install`: it installs a second,
> +        self-updating copy from npm outside the Nix store.
> +      '';
> +    };
> +
> +    package = lib.mkPackageOption pkgs "t3code-cli" {
> +      example = "t3code-cli.override { enableClaude = true; }";
> +    };

There is no t3code-cli here

```suggestion
    package = lib.mkPackageOption pkgs "t3code" {
      example = "t3code.override { enableClaude = true; }";
    };
```
