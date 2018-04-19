From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zn_poly: init at 0.9
Date: Thu, 19 Apr 2018 17:05:24 +0000
Message-ID: <38805.rc182818623@nixpkgs.nixlore.dev>
In-Reply-To: <38805.patch.28c023e2466b@nixpkgs.nixlore.dev>
References: <38805@nixpkgs.nixlore.dev> <38805.patch.28c023e2466b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38805#discussion_r182818623
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/zn_poly/default.nix b/pkgs/development/libraries/science/math/zn_poly/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  nativeBuildInputs = [
> +    python2 # needed by ./configure to create the makefile
> +  ];
> +
> +  # Tuning (either autotuning or with hand-written paramters) is possible
> +  # but not implemented here.
> +  # It seems buggy anyways (see homepage).
> +  buildFlags = "all libzn_poly.so";

The libzn_poly.so doesn't seem very portable (for instance macOS uses .dylib, Windows uses .dll). Are you sure it's needed?
