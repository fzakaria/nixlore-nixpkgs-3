From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.crypto-commons: init at unstable-2019-11-08
Date: Fri, 08 Nov 2019 23:54:17 +0000
Message-ID: <73069.rc344409730@nixpkgs.nixlore.dev>
In-Reply-To: <73069.patch.ab98be76b7a1@nixpkgs.nixlore.dev>
References: <73069@nixpkgs.nixlore.dev> <73069.patch.ab98be76b7a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73069#discussion_r344409730
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crypto-commons/default.nix b/pkgs/development/python-modules/crypto-commons/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    owner = "p4-team";
> +    repo = pname;
> +    rev = "8f54fae30c71fddbc75a6eab3b8bca1fee56fb69";
> +    sha256 = "1f5xwcqwc55b4ap2z173h38x5dny126iikp7rji0sfap6jm6gvxk";
> +  };
> +
> +  checkInputs = [ gmpy2 ];
> +

because there's no tests, at least verify you can import it correctly.
```suggestion

  pythonImportsCheck = [
    "crypto_commons.generic"
    "crypto_commons.rsa.rsa_commons"
  ];
```
