From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Sat, 17 Jun 2017 11:03:03 +0000
Message-ID: <24986.rc122566483@nixpkgs.nixlore.dev>
In-Reply-To: <24986.patch.58b281c3fbd9@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev> <24986.patch.58b281c3fbd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#discussion_r122566483
X-GitHub-Login: Mic92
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

you are missing '$' in $out here and below.
