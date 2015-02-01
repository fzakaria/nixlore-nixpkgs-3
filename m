From: "astahfrom" <astahfrom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: configureFlags needed for compiling Haskell readline on Mac OS X
Date: Sun, 01 Feb 2015 02:25:59 +0000
Message-ID: <6085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6085
X-GitHub-Login: astahfrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unsure how to add this myself, so here's the issue.
`nixpkgs.haskellngPackages.readline` fails to install on Mac OS X because the following `configureFlags` are missing:

```
--extra-include-dirs=${pkgs.readline}/include
--extra-lib-dirs=${pkgs.readline}/lib
--configure-option=--with-readline-includes=${pkgs.readline}/include
--configure-option=--with-readline-libraries=${pkgs.readline}/lib
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6085
