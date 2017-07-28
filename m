From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsWithPackages uses dependencies from wrong package set
Date: Fri, 28 Jul 2017 06:11:29 +0000
Message-ID: <27083.c318569254@nixpkgs.nixlore.dev>
In-Reply-To: <27083@nixpkgs.nixlore.dev>
References: <27083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27083#issuecomment-318569254
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to override the `counsel-projectile` package specifically:

*emacs4.nix*
```
{ system ? builtins.currentSystem }:

let
  pkgs = import <nixpkgs> { inherit system; };
  emacsWithPackages = with pkgs; (emacsPackagesNgGen emacs).emacsWithPackages;
in
  emacsWithPackages (epkgs: (with epkgs.melpaPackages; [
    counsel
    (counsel-projectile.override {
      inherit counsel;
      inherit projectile;
    })
  ]))
```
That helped me get `counsel` from `melpaPackages` instead of `melpaStablePackages`, **but** now `ivy` that `counsel` uses is the wrong version (taken from `melpaStablePackages`).

Since overriding the whole dependency tree manually to use the right package set is not viable, what are my options? Can I somehow say that all packages in `melpaPackages` should *only* use dependencies from `melpaPackages`?

Would really appreciate some input from @ttuegel or @mdorman since I'm at loss what my next step should be. Thank you!
