From: "vanschelven" <vanschelven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python-kivy: init at 1.10.0
Date: Wed, 13 Sep 2017 19:08:28 +0000
Message-ID: <29305.rc138711781@nixpkgs.nixlore.dev>
In-Reply-To: <29305.rc138566959@nixpkgs.nixlore.dev>
References: <29305@nixpkgs.nixlore.dev> <29305.rc138566959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29305#discussion_r138711781
X-GitHub-Login: vanschelven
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

It's needed during runtime.

kivy-garden is a "not invented here" package manager for kivy components, and as such uses `requests` to fetch those components. 

The real problem is that such a thing exists in the first place, and that it is an explicit dependency of Kivy. I'll talk with the kivy people about both of those issues.

In the meantime, given the fact that the present PR makes kivy-garden available, it should do so in a non-broken way, so I'll promote this to a `propagatedBuildInput`
