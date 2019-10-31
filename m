From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] WIP: Windows cross compilation via LLVM
Date: Thu, 31 Oct 2019 14:54:58 +0000
Message-ID: <72366.rc341185383@nixpkgs.nixlore.dev>
In-Reply-To: <72366.rc341180914@nixpkgs.nixlore.dev>
References: <72366@nixpkgs.nixlore.dev> <72366.rc341180914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72366#discussion_r341185383
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aws-c-common/default.nix b/pkgs/development/libraries/aws-c-common/default.nix
> @@ -11,6 +11,12 @@ stdenv.mkDerivation rec {
>      sha256 = "0a7hi4crnc3j1j39qcnd44zqdfwzw1xghcf80marx5vdf1qdzy6p";
>    };
>  
> +  # It disables it with MSVC, but CMake doesn't realize that clang for windows,
> +  # even with gcc-style flags, has the same semantic restrictions.

They are manually adding it for non-`MSVC`. CMake should have a better notion of `MSVC` / destinguish between MSVC the abi (which we are) and MSVC which we aren't since the wrappers just know gcc-style flags.
