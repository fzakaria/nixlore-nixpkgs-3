From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cherrytree: fix build
Date: Tue, 29 Oct 2019 18:39:55 +0000
Message-ID: <72261.rc340259273@nixpkgs.nixlore.dev>
In-Reply-To: <72261.patch.4932be491c06@nixpkgs.nixlore.dev>
References: <72261@nixpkgs.nixlore.dev> <72261.patch.4932be491c06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72261#discussion_r340259273
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cherrytree/default.nix b/pkgs/applications/misc/cherrytree/default.nix
> @@ -11,21 +10,16 @@ stdenv.mkDerivation rec {
> [...]
> -    python setup.py install --prefix="$out"
> -
> -    for file in "$out"/bin/*; do
> -        wrapProgram "$file" \
> -            --prefix PYTHONPATH : "$(toPythonPath $out):$PYTHONPATH"
> -    done
> +    runHook preInstall
> +    ${python.interpreter} setup.py install --prefix=$out

This looks pretty generic. Can't we just remove this custom installPhase?
