From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Sat, 01 Dec 2018 17:33:59 +0000
Message-ID: <50835.rc238070705@nixpkgs.nixlore.dev>
In-Reply-To: <50835.rc236080765@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev> <50835.rc236080765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#discussion_r238070705
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.11.nix b/pkgs/development/compilers/go/1.11.nix
> @@ -126,62 +137,93 @@ stdenv.mkDerivation rec {
> [...]
> +  # Go will nevertheless build a for host system that we will copy over in
> +  # the install phase.
> +  GOHOSTOS = stdenv.buildPlatform.parsed.kernel.name;
> +  GOHOSTARCH = goarch stdenv.buildPlatform;
> +
> +  # {CC,CXX}_FOR_TARGET must be only set for cross compilation case as go expect those
> +  # to be different from CC/CXX
> +  CC_FOR_TARGET = if (stdenv.hostPlatform != stdenv.targetPlatform) then

Sorry!! In https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/ghc/8.6.2.nix#L71 I did the exact same thing too (minus the null bit which is some Go thing.)
