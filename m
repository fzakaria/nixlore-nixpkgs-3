From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osslsigncode: init at unstable-2019-07-25
Date: Thu, 22 Aug 2019 17:59:14 +0000
Message-ID: <67237.rc316812132@nixpkgs.nixlore.dev>
In-Reply-To: <67237.patch.c6edb741c195@nixpkgs.nixlore.dev>
References: <67237@nixpkgs.nixlore.dev> <67237.patch.c6edb741c195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67237#discussion_r316812132
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/osslsigncode/default.nix b/pkgs/development/tools/osslsigncode/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mtrojnar";
> +    repo = pname;
> +    rev = "18810b7e0bb1d8e0d25b6c2565a065cf66bce5d7";
> +    sha256 = "02jnbr3xdsb5dpll3k65080ryrfr7agawmjavwxd0v40w0an5yq8";
> +  };
> +
> +  nativeBuildInputs = [ automake autoconf libtool libgsf pkgconfig openssl_1_1 curl ];

```suggestion
  nativeBuildInputs = [ autoreconfHook libgsf pkgconfig openssl_1_1 curl ];
```
