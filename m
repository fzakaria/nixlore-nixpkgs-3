From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gam: 7.43.04 -> 7.57.03
Date: Fri, 01 Jan 2027 14:27:11 +0000
Message-ID: <606632.rc5117056726@nixpkgs.nixlore.dev>
In-Reply-To: <606632.patch.88ae4be5dcb3@nixpkgs.nixlore.dev>
References: <606632@nixpkgs.nixlore.dev> <606632.patch.88ae4be5dcb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606632#discussion_r5117056726
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gam/package.nix b/pkgs/by-name/ga/gam/package.nix
> @@ -44,33 +67,32 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
> [...]
> +    modern-httplib2 = python3.pkgs.callPackage ./modern-httplib2.nix { };
> +
> +    updateScript = _experimental-update-script-combinators.sequence [
> +      (nix-update-script {
> +        # Only match releases, not alphas, which are tagged with a date.
> +        extraArgs = [ "--version-regex=^v([0-9.]+)$" ];
> +      })
> +      (nix-update-script { attrPath = "gam.modern-httplib2"; })

They need to be updated in separate commits.
