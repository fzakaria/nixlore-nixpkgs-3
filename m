From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] unpackerr: 0.16.1 -> 1.1.1, nixos/unpackerr: configure via environment variables
Date: Thu, 31 Dec 2026 23:44:35 +0000
Message-ID: <581672.rc5113530191@nixpkgs.nixlore.dev>
In-Reply-To: <581672.rc5110044073@nixpkgs.nixlore.dev>
References: <581672@nixpkgs.nixlore.dev> <581672.rc5110044073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581672#discussion_r5113530191
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

Sounds good thanks for talking it through.
