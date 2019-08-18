From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Updated fix for Perl programs on Darwin
Date: Sun, 18 Aug 2019 22:52:09 +0000
Message-ID: <66446.rc315005995@nixpkgs.nixlore.dev>
In-Reply-To: <66446.patch.8036b0f01515@nixpkgs.nixlore.dev>
References: <66446@nixpkgs.nixlore.dev> <66446.patch.8036b0f01515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66446#discussion_r315005995
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -89,22 +89,29 @@ let
> [...]
> +
>      outputs = ["out" "man"];
> -    # use gnused so that the preCheck command passes
> -    buildInputs = stdenv.lib.optional stdenv.isDarwin gnused;
> +
> +    buildInputs = stdenv.lib.optional stdenv.isDarwin shortenPerlShebang;
>      propagatedBuildInputs = [ FileNext ];
> +    postInstall = stdenv.lib.optional stdenv.isDarwin ''

```suggestion
    postInstall = stdenv.lib.optionalString stdenv.isDarwin ''
```
