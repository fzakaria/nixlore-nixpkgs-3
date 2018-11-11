From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs idris docs: Update and improve
Date: Sun, 11 Nov 2018 21:18:13 +0000
Message-ID: <50182.rc232504790@nixpkgs.nixlore.dev>
In-Reply-To: <50182.rc232481925@nixpkgs.nixlore.dev>
References: <50182@nixpkgs.nixlore.dev> <50182.rc232481925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50182#discussion_r232504790
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/idris.section.md b/doc/languages-frameworks/idris.section.md
> @@ -1,39 +1,113 @@
> [...]
> -builtins
> ----------
> +This however only provides the `prelude` and `base` libraries. To install additional libraries:
>  
> -This is a list of all of the libraries that come packaged with Idris
> -itself.
> +```
> +$ nix-env -iE 'pkgs: with pkgs.idrisPackages; with-packages [ contrib pruviloj ]'

@srhb Both `with-packages` and all Idris packages are in `pkgs.idrisPackages`, this would turn out like this:

```
nix-env -iE 'pkgs: pkgs.idrisPackages.with-packages (with pkgs.idrisPackages; [ contrib pruviloj ])'
```

I'd personally prefer the current, less verbose option, but I do see the argument being made. I'll probably change this later
