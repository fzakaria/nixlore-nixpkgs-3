From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] color_coded: init at 2017-10-30
Date: Fri, 29 Dec 2017 23:06:04 +0000
Message-ID: <33060.rc159110259@nixpkgs.nixlore.dev>
In-Reply-To: <33060.patch.2819db452f93@nixpkgs.nixlore.dev>
References: <33060@nixpkgs.nixlore.dev> <33060.patch.2819db452f93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33060#discussion_r159110259
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
> @@ -941,6 +942,35 @@ rec {
> [...]
> +    buildInputs = [
> +      stdenv
> +      cmake
> +      lua51Packages.lua
> +      ncurses
> +      zlib
> +      llvm_39
> +      llvmPackages.clang.cc

I think this might be causing the darwin failure, since the stdenv there already uses clang.
