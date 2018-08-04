From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Allow overriding the spell checker language
Date: Sat, 04 Aug 2018 14:04:48 +0000
Message-ID: <44456.rc207709409@nixpkgs.nixlore.dev>
In-Reply-To: <44456.patch.b6665f02ac65@nixpkgs.nixlore.dev>
References: <44456@nixpkgs.nixlore.dev> <44456.patch.b6665f02ac65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44456#discussion_r207709409
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
> @@ -3,9 +3,24 @@
> [...]
> +      # E.g. "de_DE" -> "de-de" (spellcheckerLanguage -> hunspellDict)
> +      spellLangComponents = splitString "_" spellcheckerLanguage;
> +      hunspellDict = elemAt spellLangComponents 0 + "-" + toLower (elemAt spellLangComponents 1);
> +    in if spellcheckerLanguage != null
> +      then ''
> +        --set HUNSPELL_DICTIONARIES "${hunspellDicts.${hunspellDict}}/share/hunspell" \
> +        --set LC_MESSAGES "${spellcheckerLanguage}"''
> +      else "");

You already merged it, but these parens are unnecessary
