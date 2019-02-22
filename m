From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow using LLVM for cross compilation toolchain
Date: Fri, 22 Feb 2019 20:22:56 +0000
Message-ID: <55750.rc259497864@nixpkgs.nixlore.dev>
In-Reply-To: <55750.rc259489390@nixpkgs.nixlore.dev>
References: <55750@nixpkgs.nixlore.dev> <55750.rc259489390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55750#discussion_r259497864
X-GitHub-Login: dtzWill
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

I believe you, but am a bit surprised by this.  Is this because of the way we do things or do LLVM bits not support split debug info? Or is "split"/"separate" an important difference? O:)
