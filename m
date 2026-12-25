From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.notmuch: fix build
Date: Fri, 25 Dec 2026 14:59:11 +0000
Message-ID: <607249.patch.d541f8c166d8@nixpkgs.nixlore.dev>
In-Reply-To: <607249@nixpkgs.nixlore.dev>
References: <607249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607249/commits/d541f8c166d897bdecc4ddfe8d17ae4612b9e9ab
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build currently fails with

```
The 'notmuch' derivation has version '0.40' but .dist-info/METADATA specifies version '0.38.3'.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation's version.
```

We can't use pyprojectVersionPatchHook as there's no pyproject.toml
to patch.
---
 pkgs/development/python-modules/notmuch/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/notmuch/default.nix b/pkgs/development/python-modules/notmuch/default.nix
index edec6b8d5e21..d46b63d9bff0 100644
--- a/pkgs/development/python-modules/notmuch/default.nix
+++ b/pkgs/development/python-modules/notmuch/default.nix
@@ -19,6 +19,9 @@ buildPythonPackage {
   ];
 
   postPatch = ''
+    substituteInPlace notmuch/version.py \
+      --replace-fail "__VERSION__ = '0.38.3'" "__VERSION__ = '${notmuch.version}'"
+
     sed -i -e '/CDLL/s@"libnotmuch\.@"${notmuch}/lib/libnotmuch.@' \
       notmuch/globals.py
   '';
