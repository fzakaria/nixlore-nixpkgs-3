From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update biblesync+sword
Date: Tue, 14 Apr 2020 16:25:11 +0000
Message-ID: <84631.rc408269880@nixpkgs.nixlore.dev>
In-Reply-To: <84631.patch.968ccdbc3921@nixpkgs.nixlore.dev>
References: <84631@nixpkgs.nixlore.dev> <84631.patch.968ccdbc3921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84631#discussion_r408269880
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sword/default.nix b/pkgs/development/libraries/sword/default.nix
> @@ -34,9 +27,18 @@ stdenv.mkDerivation rec {
> [...]
> +      also create Bible study software for all readers, students, scholars, and
> +      translators of the Bible, and have a growing collection of many hundred
> +      texts in around 100 languages.
> +    '';
>      license = licenses.gpl2;
> -    maintainers = [ maintainers.piotr maintainers.AndersonTorres ];
> +    maintainers = with maintainers; [ piotr AndersonTorres ];
> +    platforms = platforms.linux;

is that a fix ? or a workaround ? ihttp://www.crosswire.org/faq/#Questions_about_the_platforms_our_software_runs_upon seems to suggest a mac version is ok
