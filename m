From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mnist: init at 2018-11-16
Date: Mon, 03 Dec 2018 06:36:32 +0000
Message-ID: <50448.rc238156104@nixpkgs.nixlore.dev>
In-Reply-To: <50448.patch.9572ebe3b8a6@nixpkgs.nixlore.dev>
References: <50448@nixpkgs.nixlore.dev> <50448.patch.9572ebe3b8a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50448#discussion_r238156104
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/machine-learning/mnist/default.nix b/pkgs/data/machine-learning/mnist/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +      sha256 = "1imf0i194ndjxzxdx87zlgn728xx3p1qhq1ssbmnvv005vwn1bpp";
> +    };
> +  };
> +in
> +  stdenvNoCC.mkDerivation rec {
> +    name = "mnist-${version}";
> +    version = "2018-11-16";
> +    installPhase = ''

Can just use `buildCommand = ...` and drop `phases` override.
