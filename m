From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aspell: add all missing official dictionaries
Date: Sun, 17 Feb 2019 00:58:39 +0000
Message-ID: <53143.rc257483481@nixpkgs.nixlore.dev>
In-Reply-To: <53143.patch.098c442674eb@nixpkgs.nixlore.dev>
References: <53143@nixpkgs.nixlore.dev> <53143.patch.098c442674eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53143#discussion_r257483481
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aspell/dictionaries.nix b/pkgs/development/libraries/aspell/dictionaries.nix
> @@ -53,6 +53,53 @@ let
> [...]
> +        latestVersion=$(nix eval --raw "(with builtins; head (sort (a: b: compareVersions a b > 0) $versions))")
> +
> +        update-source-version aspellDicts.${language} "$latestVersion"
> +      '';
> +
> +      meta = {
> +        homepage = "http://ftp.gnu.org/gnu/aspell/dict/0index.html";
> +      } // (args.meta or {});

This line is useless with the `// removeAttrs args [ ... ]` below: `args.meta` would override the whole `meta` anyway. I guess you forgot `"meta"` in the list below?
