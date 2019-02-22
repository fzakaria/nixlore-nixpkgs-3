From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow using LLVM for cross compilation toolchain
Date: Fri, 22 Feb 2019 19:54:42 +0000
Message-ID: <55750.rc259489390@nixpkgs.nixlore.dev>
In-Reply-To: <55750@nixpkgs.nixlore.dev>
References: <55750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55750#discussion_r259489390
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/musl/default.nix b/pkgs/os-specific/linux/musl/default.nix
> @@ -92,7 +92,7 @@ stdenv.mkDerivation rec {
>    outputs = [ "out" "dev" ];
>  
>    dontDisableStatic = true;
> -  separateDebugInfo = true;
> +  separateDebugInfo = !(stdenv.hostPlatform.useLLVM or false);

This should be set for everything - separate-debug-info relies on gcc binutils
