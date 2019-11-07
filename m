From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add the missing pyjson5 module
Date: Thu, 07 Nov 2019 16:48:33 +0000
Message-ID: <72974.rc343758187@nixpkgs.nixlore.dev>
In-Reply-To: <72974.patch.5c56c3b07181@nixpkgs.nixlore.dev>
References: <72974@nixpkgs.nixlore.dev> <72974.patch.5c56c3b07181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72974#discussion_r343758187
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyjson5/default.nix b/pkgs/development/python-modules/pyjson5/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    python setup.py install --prefix=/usr --root=$out --skip-build --optimize=1
> +    rm -r $out/usr/lib/*/site-packages/{README.md,tests} 
> +  '';
> + 
> +  checkPhase = ''

So tests work? Then set `doCheck = true;`.
