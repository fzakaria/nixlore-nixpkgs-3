From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Sat, 17 Jun 2017 19:16:02 +0000
Message-ID: <24986.rc122575072@nixpkgs.nixlore.dev>
In-Reply-To: <24986.rc122566483@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev> <24986.rc122566483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#discussion_r122575072
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/onboard/default.nix b/pkgs/applications/misc/onboard/default.nix
> @@ -0,0 +1,122 @@
> [...]
> +        --replace "/usr/bin/yelp" "${pkgs.yelp}/bin/yelp"
> +
> +      substituteInPlace  ./Onboard/SpellChecker.py \
> +        --replace "/usr/share/hunspell" ${pkgs.hunspell}/bin/hunspell \
> +        --replace "/usr/lib" "$out/lib"
> +
> +      substituteInPlace  ./data/org.onboard.Onboard.service  \
> +        --replace "/usr/bin" "out/bin"

Thanks.
