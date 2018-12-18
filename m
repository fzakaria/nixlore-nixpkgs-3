From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Major tesseract improvements
Date: Tue, 18 Dec 2018 13:03:18 +0000
Message-ID: <52379.rc242527558@nixpkgs.nixlore.dev>
In-Reply-To: <52379.rc242521643@nixpkgs.nixlore.dev>
References: <52379@nixpkgs.nixlore.dev> <52379.rc242521643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52379#discussion_r242527558
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/tesseract/get-language-hashes.sh b/pkgs/applications/graphics/tesseract/get-language-hashes.sh
> @@ -0,0 +1,44 @@
> [...]
> +    fi
> +done
> +
> +if [[ $localLangs ]]; then
> +  langCodes=$(nix eval --raw '(
> +    with (import ../../../.. { config = {}; overlays = []; });
> +    let
> +      languages = (pkgs.callPackage ./languages.nix {}).v3;

Then maybe allow passing a space-separated list of languages as a single argument? All that current-Nixpkgs-list extraction magic seems to lack a use-case…
