From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: make extensible
Date: Sat, 07 Apr 2018 05:12:17 +0000
Message-ID: <38522.rc179908777@nixpkgs.nixlore.dev>
In-Reply-To: <38522.rc179868017@nixpkgs.nixlore.dev>
References: <38522@nixpkgs.nixlore.dev> <38522.rc179868017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38522#discussion_r179908777
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/default.nix b/lib/default.nix
> @@ -5,13 +5,16 @@
> [...]
>  let
>  
> -  callLibs = file: import file { inherit lib; };
> +  fixedPoints = import ./fixed-points.nix {};
> +
> +  lib = fixedPoints.makeExtensible (self: let
> +    callLibs = file: import file { lib = self; };
> +  in rec {

Don't use `rec`. Use `with self;` instead.
