From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Chili sddm theme
Date: Mon, 08 Apr 2019 21:41:03 +0000
Message-ID: <59016.rc273250020@nixpkgs.nixlore.dev>
In-Reply-To: <59016.rc272651301@nixpkgs.nixlore.dev>
References: <59016@nixpkgs.nixlore.dev> <59016.rc272651301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59016#discussion_r273250020
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/themes/sddm/chili/default.nix b/pkgs/misc/themes/sddm/chili/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "MarianArlt";
> +    repo = "sddm-chili";
> +    rev = "${version}";
> +    sha256 = "036fxsa7m8ymmp3p40z671z163y6fcsa9a641lrxdrw225ssq5f3";
> +  };
> +
> +  buildInputs = [ qtbase qtquickcontrols qtgraphicaleffects ];

Hm indeed, somehow something is putting them in propagated build inputs. I always find that a bit magical, but it seems to work.
