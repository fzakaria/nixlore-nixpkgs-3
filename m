From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake: 3.13.4 -> 3.14.5
Date: Thu, 27 Jun 2019 23:49:45 +0000
Message-ID: <63704.rc298410684@nixpkgs.nixlore.dev>
In-Reply-To: <63704.patch.1d774a6b2fd7@nixpkgs.nixlore.dev>
References: <63704@nixpkgs.nixlore.dev> <63704.patch.1d774a6b2fd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63704#discussion_r298410684
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/default.nix b/pkgs/development/tools/build-managers/cmake/default.nix
> @@ -13,24 +13,20 @@
> [...]
> -  majorVersion = "3.13";
> -  minorVersion = "4";
> -  # from https://cmake.org/files/v3.13/cmake-3.13.4-SHA-256.txt for cmake-3.13.4.tar.gz
> -  sha256 = "fdd928fee35f472920071d1c7f1a6a2b72c9b25e04f7a37b409349aef3f20e9b";
> -  version = "${majorVersion}.${minorVersion}";
> +  lib = stdenv.lib;
> +  os = lib.optionalString;
> +  version = "3.14.5";

`version` and `sha256` don't need to be up here anymore, right?
