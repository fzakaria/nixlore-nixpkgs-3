From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 2019-05-03
Date: Wed, 15 May 2019 01:12:14 +0000
Message-ID: <58312.rc284056070@nixpkgs.nixlore.dev>
In-Reply-To: <58312.patch.74cdd032c69f@nixpkgs.nixlore.dev>
References: <58312@nixpkgs.nixlore.dev> <58312.patch.74cdd032c69f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58312#discussion_r284056070
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/yuzu/default.nix b/pkgs/misc/emulators/yuzu/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    fetchSubmodules = true;
> +    deepClone = true;  # Yuzu's CMake submodule check uses .git presence.
> +    branchName = "master";  # For nicer in-app version numbers.
> +    rev = "1f72bb733f743d55ac890c990f0fefea9a0ef290";
> +    sha256 = "0lvw1i3601ycc6ipnssq398hcgsaq2an91wic46ppd5qqlck50fi";
> +  };
> +
> +  enableParallelBuilding = true;

From the nixpkgs manual:
> Unless set to false, some build systems with good support for parallel building including cmake, meson, and qmake will set it to true.

Therefore this line is redundant.
