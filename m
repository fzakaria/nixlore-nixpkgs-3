From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchGoModules: init, add consumer
Date: Mon, 14 Dec 2026 05:51:53 +0000
Message-ID: <578640.rc4908844585@nixpkgs.nixlore.dev>
In-Reply-To: <578640.rc4403610534@nixpkgs.nixlore.dev>
References: <578640@nixpkgs.nixlore.dev> <578640.rc4403610534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578640#discussion_r4908844585
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

fixed thanks
