From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Mon, 04 Dec 2017 11:37:03 +0000
Message-ID: <24986.rc154624355@nixpkgs.nixlore.dev>
In-Reply-To: <24986.rc154518102@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev> <24986.rc154518102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#discussion_r154624355
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/onboard/default.nix b/pkgs/applications/misc/onboard/default.nix
> @@ -0,0 +1,144 @@
> [...]
> +    substituteInPlace  ./Onboard/Indicator.py \
> +      --replace   "/usr/bin/yelp" "${yelp}/bin/yelp"
> +
> +    substituteInPlace  ./gnome/Onboard_Indicator@onboard.org/extension.js \
> +      --replace "/usr/bin/yelp" "${yelp}/bin/yelp"
> +
> +    substituteInPlace  ./Onboard/SpellChecker.py \
> +      --replace "/usr/share/hunspell" ${hunspell}/bin/hunspell \

Yes, for the `nose` and `aspellWithDicts`.

What `buildInputs` does is that it adds the packages to `PATH` and other variables like `NIX_CFLAGS_COMPILE`. Since the source code only contains the absolute path to `hunspell` binary, adding the `hunspellWithDicts` to inputs will not have any effect.

Adding the `aspellWithDicts` to inputs, on the other hand, will be useful, since it is called with just the program name.

Also please note that unless the `PATH` is copied e.g. to a wrapper, or binary in the path fixed during build using, for example, using `which` command – and python packages usually do no such things – it will not have any effect on the resulting package.

----

Yes, you will need to have any derivations you use injected through a function parameter.
