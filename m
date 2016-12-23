From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hhpc: init at 0.3.1
Date: Fri, 23 Dec 2016 10:32:28 +0000
Message-ID: <21363.rc93750576@nixpkgs.nixlore.dev>
In-Reply-To: <21363.patch.54be55f47c1c@nixpkgs.nixlore.dev>
References: <21363@nixpkgs.nixlore.dev> <21363.patch.54be55f47c1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21363#discussion_r93750576
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hhpc/default.nix b/pkgs/tools/misc/hhpc/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "aktau";
> +    repo = "hhpc";
> +    rev = "v${version}";
> +    sha256 = "1djsw1r38mh6zx0rbyn2cfa931hyddib4fl3i27c4z7xinl709ss";
> +  };
> +
> +  buildInputs = [ xorg.libX11 pkgconfig ];

Please add pkgconfig to nativeBuildInputs instead of buildInputs. See eg. https://nixos.org/wiki/CrossCompiling
