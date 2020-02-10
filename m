From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc, openssl: unbreak cross eval (with minor caveats)
Date: Mon, 10 Feb 2020 16:33:50 +0000
Message-ID: <79738.rc377175327@nixpkgs.nixlore.dev>
In-Reply-To: <79738.patch.c2038483fda4@nixpkgs.nixlore.dev>
References: <79738@nixpkgs.nixlore.dev> <79738.patch.c2038483fda4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79738#discussion_r377175327
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -36,7 +36,9 @@ let
>  
>      outputs = [ "bin" "dev" "out" "man" ] ++ optional withDocs "doc";
>      setOutputFlags = false;
> -    separateDebugInfo = !(stdenv.hostPlatform.useLLVM or false) && stdenv.cc.isGNU;
> +    separateDebugInfo = !(stdenv.hostPlatform.useLLVM or false)
> +      && stdenv.hostPlatform == stdenv.buildPlatform # unable to fix infinite recursion on stdenv.cc
> +      && stdenv.cc.isGNU;

the fix is good, but it sounds like we need to tweak llvm to work with separate-debug-info.sh, since I bet that everything is broken, not just openssl.
