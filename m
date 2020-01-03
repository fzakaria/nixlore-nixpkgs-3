From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP grpc: fix static musl build
Date: Fri, 03 Jan 2020 12:41:06 +0000
Message-ID: <76877.rc362795850@nixpkgs.nixlore.dev>
In-Reply-To: <76877.patch.c5c137ded69e@nixpkgs.nixlore.dev>
References: <76877@nixpkgs.nixlore.dev> <76877.patch.c5c137ded69e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76877#discussion_r362795850
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/9/default.nix b/pkgs/development/compilers/gcc/9/default.nix
> @@ -5,7 +5,7 @@
>  , langGo ? false
>  , profiledCompiler ? false
>  , staticCompiler ? false
> -, enableShared ? true
> +, enableShared ? !stdenv.targetPlatform.isMusl

this is an ugly fix for protobuf https://github.com/NixOS/nixpkgs/issues/76873
