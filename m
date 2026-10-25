From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mitos: init at 0.4.0
Date: Sun, 25 Oct 2026 14:38:40 +0000
Message-ID: <576743.rc4371201712@nixpkgs.nixlore.dev>
In-Reply-To: <576743.rc4370695133@nixpkgs.nixlore.dev>
References: <576743@nixpkgs.nixlore.dev> <576743.rc4370695133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576743#discussion_r4371201712
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025143840.HMD6Y17NvAMZxm6rGFokcyqmccF0Evvmg_USbCZmVjU@z>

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

> mitos expects the exact languages.toml names, and generate_grammars.py changes _ to - in grammars.json

I didnt know about this limitation before so I assume it's the same as Helix.

I also tried locally and didnt figure out anyway to do this without using some kind of script. Would symlinking the grammar using `ln -s ...` work here? Otherwise we can drop this I think.
