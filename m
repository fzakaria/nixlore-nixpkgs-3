From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mitos: init at 0.4.0
Date: Sun, 25 Oct 2026 11:36:25 +0000
Message-ID: <576743.rc4370695133@nixpkgs.nixlore.dev>
In-Reply-To: <576743.patch.ad34c27eb9c6@nixpkgs.nixlore.dev>
References: <576743@nixpkgs.nixlore.dev> <576743.patch.ad34c27eb9c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576743#discussion_r4370695133
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025113625.3OgUtYmD7dWw_uvgawJPxpOVSFqvxUS0n-D2G2aGNUM@z>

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

Very nit: I disagree with Helix's implementation of the grammar bundle here. The original PR did it this way to reduce the number of derivations built. However, imo, using something like `linkFarm` to build the grammar and avoiding downloading the whole grammar bundle everytime would be better.
