From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetry2nix: init at 1.1.0
Date: Sun, 29 Dec 2019 17:16:41 +0000
Message-ID: <76646.rc361862448@nixpkgs.nixlore.dev>
In-Reply-To: <76646.r336967538@nixpkgs.nixlore.dev>
References: <76646@nixpkgs.nixlore.dev> <76646.r336967538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76646#discussion_r361862448
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/poetry/default.nix b/pkgs/development/python-modules/poetry/default.nix
> @@ -1,93 +1,64 @@
> [...]
> -    tomlkit
> -  ] ++ lib.optionals (isPy27 || isPy34) [ typing pathlib2 glob2 ]
> -    ++ lib.optionals isPy27 [ virtualenv functools32 subprocess32 ];
> +    mkdir -p $out/bin
> +    cat > $out/bin/poetry <<EOF
> +    #!${runtimeShell}
> +    export PYTHONPATH=$out/lib/${python.libPrefix}/site-packages:$PYTHONPATH
> +    exec ${python}/bin/python -m poetry "\$@"

${python.interpreter}
