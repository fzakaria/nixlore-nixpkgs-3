From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rawtherapee: 5.0-r1 -> 5.2
Date: Sun, 03 Sep 2017 09:37:02 +0000
Message-ID: <28920.rc136712642@nixpkgs.nixlore.dev>
In-Reply-To: <28920.patch.893f7337632f@nixpkgs.nixlore.dev>
References: <28920@nixpkgs.nixlore.dev> <28920.patch.893f7337632f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28920#discussion_r136712642
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/rawtherapee/default.nix b/pkgs/applications/graphics/rawtherapee/default.nix
> @@ -22,6 +22,8 @@ stdenv.mkDerivation rec {
>  
>    cmakeFlags = [
>      "-DPROC_TARGET_NUMBER=2"
> +    "-DCACHE_NAME_SUFFIX=\"\""
> +    "-DCMAKE_BUILD_TYPE=\"release\""

`release` is the default build type: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L52
