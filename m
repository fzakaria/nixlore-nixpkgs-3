From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Sun, 25 Nov 2018 16:51:17 +0000
Message-ID: <50835.rc236080972@nixpkgs.nixlore.dev>
In-Reply-To: <50835.rc236080765@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev> <50835.rc236080765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#discussion_r236080972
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

You can also a do `depsBuildTarget = [ targetPackages.stdenv.cc ]` and its env hook will set `CC_FOR_TARGET` to the executable name (no path though).
