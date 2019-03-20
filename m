From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] purescript: fix purescript derivation using easy-purescript-nix
Date: Wed, 20 Mar 2019 13:35:06 +0000
Message-ID: <57927.rc267339228@nixpkgs.nixlore.dev>
In-Reply-To: <57927.patch.5aaf79d189a5@nixpkgs.nixlore.dev>
References: <57927@nixpkgs.nixlore.dev> <57927.patch.5aaf79d189a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57927#discussion_r267339228
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/purescript/purescript/default.nix b/pkgs/development/compilers/purescript/purescript/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +in pkgs.stdenv.mkDerivation rec {
> +  name = "purs-simple";
> +  version = "v0.12.3";
> +
> +  src =
> +    if pkgs.stdenv.isDarwin
> +    then
> +    pkgs.fetchurl {

```suggestion
    fetchurl {
```
