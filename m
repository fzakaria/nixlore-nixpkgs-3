From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dodgy: init at 0.2.1
Date: Tue, 07 Jan 2020 23:24:17 +0000
Message-ID: <77255.rc364000333@nixpkgs.nixlore.dev>
In-Reply-To: <77255.patch.c06d4d28387b@nixpkgs.nixlore.dev>
References: <77255@nixpkgs.nixlore.dev> <77255.patch.c06d4d28387b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77255#discussion_r364000333
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dodgy/default.nix b/pkgs/development/python-modules/dodgy/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    rev = "7955edb5b0b8ab23c6cfc365e72d61cc1adedc11";
> +    sha256 = "09a3x21kriw7x90la35niqfi2s4flj59amxc59n6z26pjn6h6vqg";
> +  };
> +
> +  # Tests are not passing:
> +  #   $ git clone git@github.com:landscapeio/dodgy.git
> +  #   $ tox
> +  doCheck = false;

tox just abstracts over python interpreter versions, taken from tox.ini:

```
  checkInputs = [ nose mock ];
  checkPhase = ''
    nosetests -s
  '';
```
