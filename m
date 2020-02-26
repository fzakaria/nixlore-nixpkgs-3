From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thinkpad-scripts: init at 4.12.0
Date: Wed, 26 Feb 2020 08:02:43 +0000
Message-ID: <81007.rc384324749@nixpkgs.nixlore.dev>
In-Reply-To: <81007.rc383720728@nixpkgs.nixlore.dev>
References: <81007@nixpkgs.nixlore.dev> <81007.rc383720728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81007#discussion_r384324749
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/thinkpad-scripts/default.nix b/pkgs/tools/misc/thinkpad-scripts/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "thinkpad-scripts";
> +    rev = "v${version}";
> +    sha256 = "08adx8r5pwwazbnfahay42l5f203mmvcn2ipz5hg8myqc9jxm2ky";
> +  };
> +
> +  makeFlags = [
> +    "DESTDIR=$(out)"
> +    "SPHINXBUILD=${python3Packages.sphinx}/bin/sphinx-build"

You don't have to (though I would have suggested a patch upstream) - you can use split output, see https://nixos.org/nixpkgs/manual/#sec-multiple-outputs- .
