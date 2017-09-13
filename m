From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python-kivy: init at 1.10.0
Date: Wed, 13 Sep 2017 09:20:25 +0000
Message-ID: <29305.rc138566959@nixpkgs.nixlore.dev>
In-Reply-To: <29305.patch.fa37afb6e908@nixpkgs.nixlore.dev>
References: <29305@nixpkgs.nixlore.dev> <29305.patch.fa37afb6e908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29305#discussion_r138566959
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11176,6 +11176,29 @@ in {
> [...]
> +    name = "kivy-garden-0.1.4";
> +
> +    src = pkgs.fetchurl {
> +      url = "mirror://pypi/k/kivy-garden/${name}.tar.gz";
> +      sha256 = "0wkcpr2zc1q5jb0bi7v2dgc0vs5h1y7j42mviyh764j2i0kz8mn2";
> +    };
> +
> +    buildInputs = with self; [ requests ];

Is this not needed during runtime? Or is it needed for the tests? In case of the latter, use `checkInputs`.
