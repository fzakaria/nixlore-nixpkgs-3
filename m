From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mathematica: 11.3.0 -> 12.0.0
Date: Thu, 27 Jun 2019 16:06:13 +0000
Message-ID: <63843.rc298255280@nixpkgs.nixlore.dev>
In-Reply-To: <63843.patch.fcd78072ef27@nixpkgs.nixlore.dev>
References: <63843@nixpkgs.nixlore.dev> <63843.patch.fcd78072ef27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63843#discussion_r298255280
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
> @@ -0,0 +1,147 @@
> [...]
> +}:
> +
> +let
> +  l10n =
> +    with stdenv.lib;
> +    with callPackage ./l10ns.nix {};
> +    flip (findFirst (l: l.lang == lang)) l10ns
> +      (throw "Language '${lang}' not supported");

If I choose `lang = "ja";` it might try to build japanese version from 11.3 sources using this new expression for 12.0.
