From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] at-spi2-atk, at-spi2-core, clutter-gtk, fribidi: updates, build with meson, adding updareScript
Date: Wed, 06 Jun 2018 22:15:33 +0000
Message-ID: <41365.rc193576216@nixpkgs.nixlore.dev>
In-Reply-To: <41365.rc193573985@nixpkgs.nixlore.dev>
References: <41365@nixpkgs.nixlore.dev> <41365.rc193573985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41365#discussion_r193576216
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fribidi/default.nix b/pkgs/development/libraries/fribidi/default.nix
> @@ -1,19 +1,23 @@
> [...]
> -  src = fetchFromGitHub {
> -    owner = "fribidi";
> -    repo = "fribidi";
> -    rev = version;
> -    sha256 = "10q5jfch5qzrj2w4fbkr086ank66plx8hp7ra9a01irj80pbk96d";
> +  # NOTE: 2018-06-06 v1.0.4: Only URL tarball has "Have pre-generated man pages: true", which works-around upstream usage of rare ancient `c2man` fossil.
> +  src = fetchurl {
> +    url = "https://github.com/${pname}/${pname}/releases/download/v{$version}/${name}.tar.bz2";

The URL or the comment? ;]

Ok, all further changes I going to do on the next day.
