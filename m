From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsWithPackages dependency resolution is broken
Date: Mon, 07 Mar 2016 13:25:15 +0000
Message-ID: <12962.c193246985@nixpkgs.nixlore.dev>
In-Reply-To: <12962@nixpkgs.nixlore.dev>
References: <12962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12962#issuecomment-193246985
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it's still not correct, because now magit-popup comes from melpaStablePackages rather than melpaPackages, like it should.

That is not how dependency resolution is supposed to work. We can only have one version of every package in the dependency set, so all dependencies are resolved in the top level set. It's true that sometimes packages from `melpaPackages` will have outdated dependencies, but that's a necessary evil of working with an interpreted language (Emacs Lisp). The solution is to do this:

```
let
  customEmacsPackages = emacsPackagesNg.override (super: self: {
    inherit (self.melpaPackages) magit magit-popup;
  });
in
  customEmacsPackages.emacsWithPackages (...)
```
