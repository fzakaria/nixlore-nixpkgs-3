From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Sat, 14 Jan 2017 01:30:52 +0000
Message-ID: <21268.rc96103825@nixpkgs.nixlore.dev>
In-Reply-To: <21268.rc96102038@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev> <21268.rc96102038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#discussion_r96103825
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boehm-gc/default.nix b/pkgs/development/libraries/boehm-gc/default.nix
> @@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
>    doCheck = true;
>  
>    # Don't run the native `strip' when cross-compiling.
> -  dontStrip = stdenv ? cross;
> +  dontStrip = crossSystem != null;

That would be `hostPlatform`, existing names keep their old semantics. See my "confession" on names above.
