From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Sat, 01 Dec 2018 15:02:57 +0000
Message-ID: <50835.rc238066065@nixpkgs.nixlore.dev>
In-Reply-To: <50835.rc236080765@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev> <50835.rc236080765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#discussion_r238066065
X-GitHub-Login: Mic92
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

The first case does not cover the second one apparently.
If I try to cross-compile the go compiler itself I will end up with a non-native C compiler.
