From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Add `buildNixShellImage`
Date: Sun, 14 Nov 2021 22:08:06 +0000
Message-ID: <78967.rc748916925@nixpkgs.nixlore.dev>
In-Reply-To: <78967.rc631369196@nixpkgs.nixlore.dev>
References: <78967@nixpkgs.nixlore.dev> <78967.rc631369196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78967#discussion_r748916925
X-GitHub-Login: roberth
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

You could use `(buildLayeredImage args).stream` to solve that part of the problem.
I feel the increasing number of interfaces for building docker images is starting to become a problem, so I'm not excited about having a function that returns arguments for another function. I'd like to experiment with a more powerful interface during Ocean Sprint, so I'll know more in a month.
