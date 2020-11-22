From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next that includes gcc8
Date: Sun, 22 Nov 2020 08:13:29 +0000
Message-ID: <68244.rc528299477@nixpkgs.nixlore.dev>
In-Reply-To: <68244.rc527692016@nixpkgs.nixlore.dev>
References: <68244@nixpkgs.nixlore.dev> <68244.rc527692016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68244#discussion_r528299477
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -71,48 +92,61 @@ if disabled
> [...]
>  
>    LANG = "${if python.stdenv.isDarwin then "en_US" else "C"}.UTF-8";
>  
>    # Python packages don't have a checkPhase, only an installCheckPhase
>    doCheck = false;
> -  doInstallCheck = doCheck;
> -  installCheckInputs = checkInputs;
> +  doInstallCheck = attrs.doCheck or true;

Nitpick: Nix's "or" works for missing attributes, not for null or "falsy values".

```
nix-repl> a = { x = null; }     

nix-repl> a
{ x = null; }

nix-repl> a.x or false
null
```
