From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.uarray: init at 0.4
Date: Wed, 28 Nov 2018 00:38:29 +0000
Message-ID: <51080.rc236902504@nixpkgs.nixlore.dev>
In-Reply-To: <51080.patch.ab8bd6e34ede@nixpkgs.nixlore.dev>
References: <51080@nixpkgs.nixlore.dev> <51080.patch.ab8bd6e34ede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51080#discussion_r236902504
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbval/default.nix b/pkgs/development/python-modules/nbval/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  buildInputs = [ glibcLocales ];
> +  propagatedBuildInputs = [ coverage ipykernel jupyter_client nbformat pytest six ];
> +
> +  # tests freeze
> +  doCheck = false;
> +
> +  checkPhase = ''

You've disabled the check phase and you've done something here. Is this for like if the tests don't freeze anymore?
