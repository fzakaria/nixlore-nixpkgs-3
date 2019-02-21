From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luajit, lmdb: cross-compilation fixes
Date: Thu, 21 Feb 2019 10:54:07 +0000
Message-ID: <56143.rc258876067@nixpkgs.nixlore.dev>
In-Reply-To: <56143.rc258875709@nixpkgs.nixlore.dev>
References: <56143@nixpkgs.nixlore.dev> <56143.rc258875709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56143#discussion_r258876067
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/luajit/default.nix b/pkgs/development/interpreters/luajit/default.nix
> @@ -20,24 +20,23 @@ stdenv.mkDerivation rec {
> [...]
>    configurePhase = false;
>  
> +  makeFlags = [
> +    "PREFIX=$(out)"
> +    "DEFAULT_CC=cc"
> +    "CROSS=${stdenv.cc.targetPrefix}"
> +    # TODO: when pointer size differs, we would need e.g. -m32
> +    "HOST_CC=${buildPackages.stdenv.cc}/bin/cc"

However since you also set a cross prefix. They are probably mean the c compiler for the build platform. In this case you can also add `depsBuildBuild = [ buildPackages.stdenv.cc ];` as this makes `cc` executable available for the build.
