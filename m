From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gleam: init at 0.5.0
Date: Tue, 17 Dec 2019 17:17:35 +0000
Message-ID: <75814.rc358922108@nixpkgs.nixlore.dev>
In-Reply-To: <75814.patch.a866b610acba@nixpkgs.nixlore.dev>
References: <75814@nixpkgs.nixlore.dev> <75814.patch.a866b610acba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75814#discussion_r358922108
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gleam/default.nix b/pkgs/development/compilers/gleam/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "lpil";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "17h573fm5b1f71ivyipl76p0vw7injm7j3cbg6plkfizcb1j5m7f";
> +  };
> +

```suggestion

  buildInputs = stdenv.lib.optionals stdenv.isDarwin [ Security ];
```
