From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] unpackerr: 0.16.1 -> 1.1.1, nixos/unpackerr: configure via environment variables
Date: Thu, 31 Dec 2026 14:38:53 +0000
Message-ID: <581672.rc5110044073@nixpkgs.nixlore.dev>
In-Reply-To: <581672.patch.e79974aad11a@nixpkgs.nixlore.dev>
References: <581672@nixpkgs.nixlore.dev> <581672.patch.e79974aad11a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581672#discussion_r5110044073
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231143853.pbC5ztMo3KDzOyZZXDx4fBYSFfAMnjSvp8NTMIq2CUE@z>

> diff --git a/pkgs/by-name/un/unpackerr/package.nix b/pkgs/by-name/un/unpackerr/package.nix
> @@ -29,12 +39,47 @@ buildGo127Module (finalAttrs: {
> [...]
> +    in
> +    [ "-skip=^${lib.join "$|^" skippedTests}$" ];
> +
>    doInstallCheck = true;
>    nativeInstallCheckInputs = [ versionCheckHook ];
>  
>    passthru = {
> +    frontend = buildNpmPackage {

could we use the [`npmBuildHook`](https://github.com/NixOS/nixpkgs/blob/master/doc/hooks/npm-build-hook.section.md) instead of a passthrough `buildNpmPackage`? That seems like what it's made for but I haven't done it before.
