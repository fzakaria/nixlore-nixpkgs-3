From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RDY] init gpg python bindings + Alot: 0.5.1 -> 0.7.0
Date: Wed, 18 Oct 2017 14:36:56 +0000
Message-ID: <30429.rc145434670@nixpkgs.nixlore.dev>
In-Reply-To: <30429.rc145396248@nixpkgs.nixlore.dev>
References: <30429@nixpkgs.nixlore.dev> <30429.rc145396248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30429#discussion_r145434670
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gpgme/default.nix b/pkgs/development/libraries/gpgme/default.nix
> @@ -4,7 +4,12 @@
> [...]
>  
>  stdenv.mkDerivation rec {
> -  name = "gpgme-1.9.0";
> +  name = "gpgme-${version}";
> +  version = "1.9.0";
> +
> +  passthru = {
> +    pythonSourceRoot = "lang/python";

While looking at clang package for an unrelated problem, I noticed it had a "python" output . Maybe I should do the same here instead ?
```
    outputs = [ "out" "python" ]
      ++ stdenv.lib.optional enableManpages "man";
```
