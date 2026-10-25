From: "giomf" <giomf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mitos: init at 0.4.0
Date: Sun, 25 Oct 2026 13:42:28 +0000
Message-ID: <576743.rc4371040099@nixpkgs.nixlore.dev>
In-Reply-To: <576743.rc4370695133@nixpkgs.nixlore.dev>
References: <576743@nixpkgs.nixlore.dev> <576743.rc4370695133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576743#discussion_r4371040099
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025134228.u5g_Y4NpPVKBJKpVTGBA9kMe3jirPWUh5LcLWEapv0k@z>

> diff --git a/pkgs/by-name/mi/mitos/package.nix b/pkgs/by-name/mi/mitos/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +        ${lib.concatMapAttrsStringSep "\n" (
> +          _: grammar:
> +          let
> +            file = "$out/grammars/${lib.replaceStrings [ "_" ] [ "-" ] grammar.language}$ext";
> +          in
> +          ''
> +            install -D ${grammar}/parser ${file}
> +            ${lib.getExe removeReferencesTo} -t ${grammar} ${file}

I ran into a problem when trying your suggestion: linkFarm needs the final grammar names at eval time, but mitos expects the exact languages.toml names, and generate_grammars.py changes _ to - in grammars.json. Recovering the real names would mean reading languages.toml at eval time (allow-import-from-derivation). I dont know how to solve this for now without touching helix and steelix.
