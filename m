From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nanod | nixos/nanod: init at 20.0
Date: Sun, 08 Mar 2020 13:03:16 +0000
Message-ID: <80161.rc389367490@nixpkgs.nixlore.dev>
In-Reply-To: <80161.patch.0e3e6f5507c5@nixpkgs.nixlore.dev>
References: <80161@nixpkgs.nixlore.dev> <80161.patch.0e3e6f5507c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80161#discussion_r389367490
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/nanod/CMakeLists.txt.patch b/pkgs/applications/blockchains/nanod/CMakeLists.txt.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/CMakeLists.txt
> ++++ b/CMakeLists.txt
> +@@ -119,7 +119,7 @@ endif (RAIBLOCKS_SECURE_RPC)
> + 
> + include_directories (${CMAKE_SOURCE_DIR})
> + 
> +-set(Boost_USE_STATIC_LIBS        ON)
> ++add_definitions(-DBOOST_LOG_DYN_LINK)

My `cmake`-fu is a bit rusty, but can't we achieve these results from various `cmake` flags in `nix`? :thinking:
