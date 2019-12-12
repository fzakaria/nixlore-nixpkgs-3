From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.buildRustPackage: Add support for setting test flags
Date: Thu, 12 Dec 2019 14:49:39 +0000
Message-ID: <75061.rc357185896@nixpkgs.nixlore.dev>
In-Reply-To: <75061.patch.7a90dd8b460b@nixpkgs.nixlore.dev>
References: <75061@nixpkgs.nixlore.dev> <75061.patch.7a90dd8b460b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75061#discussion_r357185896
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -144,10 +145,10 @@ stdenv.mkDerivation (args // {
>      runHook postBuild
>    '';
>  
> -  checkPhase = args.checkPhase or ''
> +  checkPhase = with builtins; args.checkPhase or ''

I think we prefer using `lib` here. In general having a let-binding like `let flags = lib.concatStringsSep " " cargoTestFlags; in ` would remove the need for the `with` (only need it once anyway) and make the code less repetitive.
