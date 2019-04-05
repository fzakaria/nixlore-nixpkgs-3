From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Chili sddm theme
Date: Fri, 05 Apr 2019 21:43:35 +0000
Message-ID: <59016.rc272752974@nixpkgs.nixlore.dev>
In-Reply-To: <59016.rc272651301@nixpkgs.nixlore.dev>
References: <59016@nixpkgs.nixlore.dev> <59016.rc272651301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59016#discussion_r272752974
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

Well, where are they needed? Presumably sddm uses them when it loads the theme. If this works (which I guess it does if you tested it?) then presumably sddm already has the dependencies around when it loads it. In which case you can delete these.
