From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Add `buildNixShellImage`
Date: Wed, 12 May 2021 20:18:15 +0000
Message-ID: <78967.rc631369196@nixpkgs.nixlore.dev>
In-Reply-To: <78967.patch.1d8ecd8c6925@nixpkgs.nixlore.dev>
References: <78967@nixpkgs.nixlore.dev> <78967.patch.1d8ecd8c6925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78967#discussion_r631369196
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -866,4 +869,96 @@ rec {
> [...]
> +      };
> +
> +      # A binary that calls the command to build the derivation
> +      builder = writeShellScriptBin "buildDerivation" ''
> +        exec ${lib.escapeShellArg (stringValue drv.drvAttrs.builder)} ${lib.escapeShellArgs (map stringValue drv.drvAttrs.args)}
> +      '';
> +
> +    in buildLayeredImage {

I want to override some settings in this config. I also want to use `streamLayeredImage`. So really it makes sense to just return the attrset directly and let the user decide where the image is actually realized.
