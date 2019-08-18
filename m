From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Updated fix for Perl programs on Darwin
Date: Sun, 18 Aug 2019 22:53:24 +0000
Message-ID: <66446.rc315006038@nixpkgs.nixlore.dev>
In-Reply-To: <66446.patch.8036b0f01515@nixpkgs.nixlore.dev>
References: <66446@nixpkgs.nixlore.dev> <66446.patch.8036b0f01515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66446#discussion_r315006038
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -19282,12 +19294,16 @@ let
> [...]
> +    buildInputs = stdenv.lib.optional stdenv.isDarwin shortenPerlShebang;
>      propagatedBuildInputs = [
>        LWP
>        LWPProtocolHttps
>        DataDump
>        JSON
>      ];
> +    postInstall = stdenv.lib.optional stdenv.isDarwin ''

```suggestion
    postInstall = stdenv.lib.optionalString stdenv.isDarwin ''
```
