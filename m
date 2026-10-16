From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/t3code: init
Date: Fri, 16 Oct 2026 08:47:42 +0000
Message-ID: <566470.rc4292637452@nixpkgs.nixlore.dev>
In-Reply-To: <566470.patch.c2f4f8000b35@nixpkgs.nixlore.dev>
References: <566470@nixpkgs.nixlore.dev> <566470.patch.c2f4f8000b35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566470#discussion_r4292637452
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261016084742.Bf_RlH5uBZpas5rSPtD8ArFfdVX1w743kWUMGVkGqcE@z>

> diff --git a/nixos/modules/services/web-apps/t3code.nix b/nixos/modules/services/web-apps/t3code.nix
> @@ -0,0 +1,81 @@
> [...]
> +        Do not also run `t3 service install`: it installs a second,
> +        self-updating copy from npm outside the Nix store.
> +      '';
> +    };
> +
> +    package = lib.mkPackageOption pkgs "t3code" {
> +      example = "t3code.override { enableClaude = true; }";
> +    };

After rebasing onto #555814, which has the package maintainers' approval and will likely land first, `t3code` is a `warnAlias` for `t3code-desktop`.  The service then defaults to the Electron desktop app, with the alias warning, and with `allowAliases = false`, as in CI, evaluating it fails with `t3code cannot be found in pkgs`.  The rebase only conflicts in the release notes, and git moves the `passthru.tests` hunk into `t3code-cli/package.nix` on its own.

```suggestion
    package = lib.mkPackageOption pkgs "t3code-cli" {
      example = "t3code-cli.override { enableClaude = true; }";
    };
```
