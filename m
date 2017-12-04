From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Mon, 04 Dec 2017 07:55:53 +0000
Message-ID: <24986.rc154576746@nixpkgs.nixlore.dev>
In-Reply-To: <24986.rc154518102@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev> <24986.rc154518102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#discussion_r154576746
X-GitHub-Login: johnramsden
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

So just put something like the following in ```checkInputs```? 

```
  checkInputs = [
    python3.pkgs.nose
    (aspellWithDicts (dicts: with dicts; [ en ]))
    (hunspellWithDicts [hunspellDicts.en-us])
  ];
```

Do I still just use ```aspell``` and ```hunspell``` as requirements in the function parameter list?  Or will I need to add ```aspellWithDicts``` and ```hunspellWithDicts```.
