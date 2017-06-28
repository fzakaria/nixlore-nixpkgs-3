From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Theano cleanup
Date: Wed, 28 Jun 2017 08:48:28 +0000
Message-ID: <26580.rc124485120@nixpkgs.nixlore.dev>
In-Reply-To: <26580.patch.303a3f972eab@nixpkgs.nixlore.dev>
References: <26580@nixpkgs.nixlore.dev> <26580.patch.303a3f972eab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26580#discussion_r124485120
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/Theano/default.nix b/pkgs/development/python-modules/Theano/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +          $(declare -xp | sed -e '/^[^=]\+="\('"''${NIX_STORE//\//\\/}"'\|[^\/]\)/!d')
> +          $(type -P '${command}') "\$@"
> +          EOF
> +          chmod +x "$out"
> +        '';
> +
> +      # Theano spews warnings and disabled flags if the compiler isn't named g++
> +      cxx_compiler = wrapped "g++" [ libgpuarray cudnn ];

a cuda dependency still exists because of this here
