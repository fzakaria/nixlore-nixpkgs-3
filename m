From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Bazel test shebangs
Date: Tue, 20 Aug 2019 15:27:25 +0000
Message-ID: <66723.rc315756314@nixpkgs.nixlore.dev>
In-Reply-To: <66723.patch.1f3187c1b2ae@nixpkgs.nixlore.dev>
References: <66723@nixpkgs.nixlore.dev> <66723.patch.1f3187c1b2ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66723#discussion_r315756314
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -321,10 +322,11 @@ stdenv.mkDerivation rec {
>      '';
>  
>      genericPatches = ''
> -      # Substitute python's stub shebang to plain python path. (see TODO add pr URL)
> +      # Substitute j2objc and objc wrapper's python shebang to plain python path.
>        # See also `postFixup` where python is added to $out/nix-support

both python2 and 3 are added to $out/nix-support
