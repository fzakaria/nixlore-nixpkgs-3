From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] input-fonts: init at 2016-10-06
Date: Thu, 29 Sep 2016 16:07:45 +0000
Message-ID: <19080.rc81173455@nixpkgs.nixlore.dev>
In-Reply-To: <19080.rc81143639@nixpkgs.nixlore.dev>
References: <19080@nixpkgs.nixlore.dev> <19080.rc81143639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19080#discussion_r81173455
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/input-fonts/default.nix b/pkgs/data/fonts/input-fonts/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "input-fonts-${version}";
> +  version = "2016-04-14"; # date of most recent file in downloaded archive
> +
> +  src = fetchurl {
> +    name = "${name}.zip";
> +    url = "http://input.fontbureau.com/build/?fontSelection=whole&a=0&g=0&i=0&l=0&zero=0&asterisk=0&braces=0&preset=default&line-height=1.2&accept=I+do&email=";
> +    sha256 = "01hs12j74hfys2ki6gv4hig54xhgi0vww0i2imsarnxkaksf8ccl";

This was more a question for the other people, but the problem is, that the file could change which would break the hash.
