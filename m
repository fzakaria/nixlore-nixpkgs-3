From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl-Term-Animation: init at 2.6
Date: Mon, 18 Sep 2017 20:47:53 +0000
Message-ID: <29536.rc139535997@nixpkgs.nixlore.dev>
In-Reply-To: <29536.patch.a797d8936569@nixpkgs.nixlore.dev>
References: <29536@nixpkgs.nixlore.dev> <29536.patch.a797d8936569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29536#discussion_r139535997
X-GitHub-Login: rycee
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

Should be
```
license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
```
based on the [README](https://st.aticpan.org/source/KBAUCOM/Term-Animation-2.6/README).
