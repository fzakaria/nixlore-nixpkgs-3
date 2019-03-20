From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] purescript: fix purescript derivation using easy-purescript-nix
Date: Wed, 20 Mar 2019 13:35:36 +0000
Message-ID: <57927.rc267339504@nixpkgs.nixlore.dev>
In-Reply-To: <57927.patch.5aaf79d189a5@nixpkgs.nixlore.dev>
References: <57927@nixpkgs.nixlore.dev> <57927.patch.5aaf79d189a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57927#discussion_r267339504
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/purescript/purescript/default.nix b/pkgs/development/compilers/purescript/purescript/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    if pkgs.stdenv.isDarwin
> +    then
> +    pkgs.fetchurl {
> +      url = "https://github.com/purescript/purescript/releases/download/v0.12.3/macos.tar.gz";
> +      sha256 = "1f916gv4fz571l4jvr15xjnsvjyy4nljv2ii9njwlm7k6yr5m0qn";
> +    }
> +    else
> +    pkgs.fetchurl {

```suggestion
    fetchurl {
```
