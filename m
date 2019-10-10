From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-chili: init at 0.5.5
Date: Thu, 10 Oct 2019 12:36:13 +0000
Message-ID: <70495.rc333493318@nixpkgs.nixlore.dev>
In-Reply-To: <70495.rc331787780@nixpkgs.nixlore.dev>
References: <70495@nixpkgs.nixlore.dev> <70495.rc331787780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70495#discussion_r333493318
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/chili/plasma-chili.nix b/pkgs/data/themes/chili/plasma-chili.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "MarianArlt";
> +    repo = "kde-plasma-chili";
> +    rev = "${version}";
> +    sha256 = "17pkxpk4lfgm14yfwg6rw6zrkdpxilzv90s48s2hsicgl3vmyr3x";
> +  };
> +

Or should it be using `qt.mkDerivation`? As is apparently now [the way](https://nixos.org/nixpkgs/manual/#sec-language-qt).
