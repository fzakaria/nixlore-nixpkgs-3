From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Theano cleanup
Date: Thu, 15 Jun 2017 16:47:28 +0000
Message-ID: <26580.rc122253166@nixpkgs.nixlore.dev>
In-Reply-To: <26580.patch.303a3f972eab@nixpkgs.nixlore.dev>
References: <26580@nixpkgs.nixlore.dev> <26580.patch.303a3f972eab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26580#discussion_r122253166
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/Theano/default.nix b/pkgs/development/python-modules/Theano/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +          $(declare -xp | sed -e '/^[^=]\+="\('"''${NIX_STORE//\//\\/}"'\|[^\/]\)/!d')
> +          $(type -p ${command}) "\$@"
> +          EOF
> +          chmod +x "$out"
> +        '';
> +
> +    in ''
> +      sed -i -e 's|@g++@|${wrapped "g++" [ libgpuarray ]}|' theano/configdefaults.py

Might be nicer to create a new variable, say `compiler = ${wrapped "g++" [ libgpuarray ]}` and then modify the patch to use `@compiler@` (or `@stdenv.cc@`).
