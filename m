From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wabt: include header files
Date: Thu, 07 May 2020 16:24:14 +0000
Message-ID: <87141.rc421632818@nixpkgs.nixlore.dev>
In-Reply-To: <87141.rc421615729@nixpkgs.nixlore.dev>
References: <87141@nixpkgs.nixlore.dev> <87141.rc421615729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87141#discussion_r421632818
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wabt/default.nix b/pkgs/development/tools/wabt/default.nix
> @@ -12,6 +12,8 @@ stdenv.mkDerivation rec {
>      fetchSubmodules = true;
>    };
>  
> +  patches = [ ./wasm-rt-impl.patch ];

https://github.com/WebAssembly/wabt/pull/1408 though it looks like it needs a bit of tweaking before it can be upstreamed
