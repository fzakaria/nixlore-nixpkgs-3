From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comedilib: init at 0.11.0
Date: Sat, 23 May 2020 23:03:59 +0000
Message-ID: <84243.c633151596@nixpkgs.nixlore.dev>
In-Reply-To: <84243@nixpkgs.nixlore.dev>
References: <84243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84243#issuecomment-633151596
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you intend to use lib/python3.7/site-packages/comedi.py for gnuradio?

Not really... I just noticed that the build report of it searched for comedilib support and I suspect these is not done via Python but via the c headers.

However, If I do this:
```patch
diff --git i/pkgs/top-level/python-packages.nix w/pkgs/top-level/python-packages.nix
index 86339e361cb..efd362b7fc4 100644
--- i/pkgs/top-level/python-packages.nix
+++ w/pkgs/top-level/python-packages.nix
@@ -2005,6 +2005,8 @@ in {
 
   constantly = callPackage ../development/python-modules/constantly { };
 
+  comedilib = toPythonModule pkgs.comedilib;
+
   cornice = callPackage ../development/python-modules/cornice { };
 
   cram = callPackage ../development/python-modules/cram { };
```
This works:
```
find $(nix-build -E "with import <nixpkgs> {};python3.withPackages (ps: [ps.comedilib])" -I nixpkgs=$PWD)/lib/ | grep comedi
```
