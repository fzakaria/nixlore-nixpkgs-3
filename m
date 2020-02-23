From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liberfa: init at 1.7.0
Date: Sun, 23 Feb 2020 18:24:48 +0000
Message-ID: <79842.rc383027054@nixpkgs.nixlore.dev>
In-Reply-To: <79842.patch.5fe5be3d8690@nixpkgs.nixlore.dev>
References: <79842@nixpkgs.nixlore.dev> <79842.patch.5fe5be3d8690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79842#discussion_r383027054
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/liberfa/default.nix b/pkgs/development/libraries/liberfa/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "liberfa";
> +    repo = "erfa";
> +    rev = "v${version}";
> +    sha256 = "1z4k2phrw6wwi0kax6ac80jk9c036gi7pmhmg6gaf3lk81k6xz2r";
> +  };
> +
> +  preConfigure = "./bootstrap.sh";

Have you tried discarding it? Our `autoreconfHook` usually runs the standard commands most source put in `./bootstrap.sh`.
