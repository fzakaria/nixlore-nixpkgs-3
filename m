From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell: extraLibraries behaves really strangely depending on number of elements
Date: Mon, 11 Aug 2014 00:32:42 +0000
Message-ID: <3531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3531
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we have an expression with `extraLibraries = [ gsl ];` then we get 

```
Setup: Missing dependency on a foreign library:
* Missing C library: gsl
```

It turns out that extraLibraries only works if there are at least two elements. So for example `extraLibraries = [ gsl gsl ];` works.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3531
