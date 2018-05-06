From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vlc: 2.2.8 -> 3.0.2
Date: Sun, 06 May 2018 11:17:32 +0000
Message-ID: <35124.rc186286938@nixpkgs.nixlore.dev>
In-Reply-To: <35124.patch.9a501c3e0c3f@nixpkgs.nixlore.dev>
References: <35124@nixpkgs.nixlore.dev> <35124.patch.9a501c3e0c3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35124#discussion_r186286938
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vlc/default.nix b/pkgs/applications/video/vlc/default.nix
> @@ -1,86 +1,81 @@
> [...]
> -    # Make sure we only *add* "-std=c++11" to CXXFLAGS instead of overriding the
> -    # values figured out by configure (for example "-g -O2").
> -    sed -i -re '/^ *CXXFLAGS=("[^$"]+")? *$/s/CXXFLAGS="?/&-std=c++11 /' \
> -      configure
> -  '';
> +  # vlc depends on a c11-gcc wrapper script which we don't have so we need to
> +  # set the path to the compiler
> +  BUILDCC = "${stdenv.cc}/bin/gcc";

This should probably be `buildPackages.stdenv.cc` in order for cross-compilation to work.
