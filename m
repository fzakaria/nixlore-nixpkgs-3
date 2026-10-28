From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchGoModules: init, add consumer
Date: Wed, 28 Oct 2026 17:01:05 +0000
Message-ID: <578640.rc4403610534@nixpkgs.nixlore.dev>
In-Reply-To: <578640.patch.1f443c7a2d15@nixpkgs.nixlore.dev>
References: <578640@nixpkgs.nixlore.dev> <578640.patch.1f443c7a2d15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578640#discussion_r4403610534
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261028170105.1uVFLgHW_4V2yLRWfkFiF6xIxFdJ4JJE1GnkcEeiSag@z>

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -80,130 +92,51 @@ lib.extendMkDerivation {
> [...]
> +              postBuild = finalAttrs.modPostBuild or "";
> +              sourceRoot = finalAttrs.sourceRoot or "";
> +              setSourceRoot = finalAttrs.setSourceRoot or "";
> +              env = finalAttrs.env or { };
> +            }
> +            // lib.optionalAttrs (args ? modConfigurePhase) { configurePhase = args.modConfigurePhase; }
> +            // lib.optionalAttrs (args ? modBuildPhase) { buildPhase = args.modBuildPhase; }
> +            // lib.optionalAttrs (args ? modInstallPhase) { installPhase = args.modInstallPhase; }

[Blocker]

This is a hot path.
Please optimise with dynamic attributes to avoid unnecessary set updating.

```suggestion
              ${if args ? modConfigurePhase then "configurePhase" else null} = args.modConfigurePhase;
              ${if args ? modBuildPhase then "buildPhase" else null} = args.modBuildPhase;
              ${if args ? modInstallPhase then "installPhase" else null} = args.modInstallPhase;
              env = finalAttrs.env or { };
            }
```
