From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl-Term-Animation: init at 2.6
Date: Mon, 18 Sep 2017 22:15:09 +0000
Message-ID: <29536.rc139554523@nixpkgs.nixlore.dev>
In-Reply-To: <29536.rc139535997@nixpkgs.nixlore.dev>
References: <29536@nixpkgs.nixlore.dev> <29536.rc139535997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29536#discussion_r139554523
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -13101,6 +13101,19 @@ let self = _self // overrides; _self = with self; {
> [...]
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/K/KB/KBAUCOM/${name}.tar.gz";
> +      sha256 = "7d5c3c2d4f9b657a8b1dce7f5e2cbbe02ada2e97c72f3a0304bf3c99d084b045";
> +    };
> +    propagatedBuildInputs = [ Curses ];
> +    meta = {
> +      description = "ASCII sprite animation framework";
> +      license = stdenv.lib.licenses.unknown;

Haha, this time I actually looked, but obviously didn't look in the right place :)

Will change
