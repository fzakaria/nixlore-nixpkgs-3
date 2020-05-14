From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Thu, 14 May 2020 17:38:17 +0000
Message-ID: <76653.rc425316050@nixpkgs.nixlore.dev>
In-Reply-To: <76653.rc425102445@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev> <76653.rc425102445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#discussion_r425316050
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
> @@ -0,0 +1,94 @@
> [...]
> +```
> +
> +or
> +
> +```
> +agda.withPackages (p: [ p.standard-library ])
> +```
> +

> it occurs below as well

What I wrote (with `ghc` argument) occurs below. But the suggested option without ghc is just longer, and doesn't add anything.

> I'm not sure what you mean about the interface should not exist?

I was thinking that
```
runCommandNoCC "${pname}-${version}" {
    inherit ghc;
  } ''
    "$ghc"/bin/ghc --version
  '';
```
would be overridable as `(agda.withPackages (p: [p.standard-library])).override { ghc = haskell.compiler.ghcHEAD; }`.

This, of course, depends on how often you need to override `ghc`. I was assuming this was not needed often, but  https://github.com/NixOS/nixpkgs/pull/76653#issuecomment-576810802 mentions Haskell FFI, so, perhaps, this may be a needed option.
