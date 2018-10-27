From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] znc: add configure options
Date: Sat, 27 Oct 2018 13:26:27 +0000
Message-ID: <48683.rc228712960@nixpkgs.nixlore.dev>
In-Reply-To: <48683.patch.7c1d2a09dbc7@nixpkgs.nixlore.dev>
References: <48683@nixpkgs.nixlore.dev> <48683.patch.7c1d2a09dbc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48683#discussion_r228712960
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/znc/default.nix b/pkgs/applications/networking/znc/default.nix
> @@ -24,15 +27,17 @@ stdenv.mkDerivation rec {
>      ++ optional withPython python3
>      ++ optional withTcl tcl
>      ++ optional withCyrus cyrus_sasl
> -    ++ optional withUnicode icu;
> +    ++ optional withUnicode icu
> +    ++ optional withUnicode zlib;

```suggestion
    ++ optional withZlib zlib;
```
