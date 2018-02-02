From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] llvm 6: init
Date: Fri, 02 Feb 2018 12:46:51 +0000
Message-ID: <34457.rc165635724@nixpkgs.nixlore.dev>
In-Reply-To: <34457.rc165441284@nixpkgs.nixlore.dev>
References: <34457@nixpkgs.nixlore.dev> <34457.rc165441284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34457#discussion_r165635724
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/6/llvm.nix b/pkgs/development/compilers/llvm/6/llvm.nix
> @@ -0,0 +1,171 @@
> [...]
> +
> +  # Used when creating a version-suffixed symlink of libLLVM.dylib
> +  shortVersion = with stdenv.lib;
> +    concatStringsSep "." (take 2 (splitString "." release_version));
> +in stdenv.mkDerivation (rec {
> +  name = "llvm-${version}";
> +
> +  unpackPhase = ''

These all need to be refactored, was thinking of starting with refactoring 5 and 6 (possibly 4 and earlier) since they especially are so similar.

Soon (tm)!

EDIT: err, but that's not to say cleanup would be very welcome in the meantime! :+1:
