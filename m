From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flips: init at unstable-2020-10-02
Date: Sun, 29 Mar 2020 17:48:56 +0000
Message-ID: <82860.rc399830444@nixpkgs.nixlore.dev>
In-Reply-To: <82860.rc399722260@nixpkgs.nixlore.dev>
References: <82860@nixpkgs.nixlore.dev> <82860.rc399722260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82860#discussion_r399830444
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/flips/default.nix b/pkgs/tools/compression/flips/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  buildInputs = [ gtk3 ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp flips $out/bin/flips
> +  '';
> +
> +  meta = with stdenv.lib; {

Restricted list of platforms to Linux if that's what you mean, because I don't use macOS, so it would be tricky to debug the issue. From what I can tell, `clang++` needs to be used instead of `g++` (Makefile says `CXX ?= g++`, so setting `CXX` environment variable to `clang++` should be sufficient), but even if I did fix, I couldn't really test whether it works.
