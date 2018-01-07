From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Low-impact cross fixes
Date: Sun, 07 Jan 2018 06:33:37 +0000
Message-ID: <33474.rc160041832@nixpkgs.nixlore.dev>
In-Reply-To: <33474.r87091478@nixpkgs.nixlore.dev>
References: <33474@nixpkgs.nixlore.dev> <33474.r87091478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33474#discussion_r160041832
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/4/llvm.nix b/pkgs/development/compilers/llvm/4/llvm.nix
> @@ -27,6 +28,17 @@ let
>    # Used when creating a version-suffixed symlink of libLLVM.dylib
>    shortVersion = with stdenv.lib;
>      concatStringsSep "." (take 2 (splitString "." release_version));
> +

And also skip llvm
