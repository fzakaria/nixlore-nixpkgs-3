From: "badmutex" <badmutex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtkeychain: 0.7.0 -> 0.8.0, fix darwin build
Date: Sun, 18 Mar 2018 14:39:45 +0000
Message-ID: <36834.rc175291385@nixpkgs.nixlore.dev>
In-Reply-To: <36834.rc173905508@nixpkgs.nixlore.dev>
References: <36834@nixpkgs.nixlore.dev> <36834.rc173905508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36834#discussion_r175291385
X-GitHub-Login: badmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qtkeychain/default.nix b/pkgs/development/libraries/qtkeychain/default.nix
> @@ -1,13 +1,15 @@
> [...]
>  
>  assert withQt5 -> qtbase != null;
>  assert withQt5 -> qttools != null;
> +assert stdenv.isDarwin -> darwin != null;
>  
>  stdenv.mkDerivation rec {
>    name = "qtkeychain-${if withQt5 then "qt5" else "qt4"}-${version}";
> -  version = "0.7.0";

Yea I overlooked changing `sha256`. I was seeing some odd behavior though: changing `sha256` controlled the version build, regardless of the value of `rev`, but it seems that a `nix-collect-garbage` may work around this.

1. set correct `rev` and `sha256` (eg `v0.6.0` and `0sbgy1vxabcnn1qi9dfxi6yd0gbbqfgx7sj0c381mp4xay9fxl21`)
1. `nix-build -A qtkeychain` (successfully builds)
1. built version is `0.6.0` (`set(PACKAGE_VERSION "0.6.0")` in `result/lib/cmake/QtKeychain/QtKeychainConfigVersion.cmake`)
1. fudge the `rev` but keep `sha256` (eg `rev -> v0.8.0`)
1. `nix-build -A qtkeychain` (successfully builds)
1. built version is  still`0.6.0`

I'll set the correct hash
