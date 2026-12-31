From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] unpackerr: 0.16.1 -> 1.1.1, nixos/unpackerr: configure via environment variables
Date: Thu, 31 Dec 2026 18:27:16 +0000
Message-ID: <581672.rc5111722359@nixpkgs.nixlore.dev>
In-Reply-To: <581672.rc5110044073@nixpkgs.nixlore.dev>
References: <581672@nixpkgs.nixlore.dev> <581672.rc5110044073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581672#discussion_r5111722359
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231182716.csLaSxZN-cxlMYxZPEVdmETP21NWILlhAvdvXI5OvFo@z>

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

I'm not 100%, but I think you would get conflicts like `npmBuildHook` and `buildGoModule` each trying to set `buildPhase` independently. It's also nice right now that the frontend `checkPhase` is isolated from Go completely, and backend-only updates don't force a frontend rebuild too.
