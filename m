From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twolame: init at 2017-09-27
Date: Sat, 30 Sep 2017 13:44:20 +0000
Message-ID: <29914.rc142006459@nixpkgs.nixlore.dev>
In-Reply-To: <29914.patch.6024b7abe8ef@nixpkgs.nixlore.dev>
References: <29914@nixpkgs.nixlore.dev> <29914.patch.6024b7abe8ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29914#discussion_r142006459
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/twolame/default.nix b/pkgs/development/libraries/twolame/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "njh";
> +    repo = "twolame";
> +    rev = "977c8ac55d8ca6d5f35d1d413a119dac2b3b0333";
> +    sha256 = "1rq3yc8ygzdqid9zk6pixmm4w9sk2vrlx217lhn5bjaglv7iyf7x";
> +  };
> +
> +  buildInputs = [ autoreconfHook pkgconfig libsndfile ];

Please move `autoreconfHook` and `pkgconfig` to `nativeBuildInputs`.
