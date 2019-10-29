From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cherrytree: fix build
Date: Tue, 29 Oct 2019 20:17:15 +0000
Message-ID: <72261.rc340302614@nixpkgs.nixlore.dev>
In-Reply-To: <72261.rc340259273@nixpkgs.nixlore.dev>
References: <72261@nixpkgs.nixlore.dev> <72261.rc340259273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72261#discussion_r340302614
X-GitHub-Login: prusnak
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

addressed in e167c8b23bc0b9d83a9d76f0dff53278fc1652a3
