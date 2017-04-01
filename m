From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc python: advise against withPackages
Date: Sat, 01 Apr 2017 17:03:04 +0000
Message-ID: <24537.patch.93aaaf755b5b@nixpkgs.nixlore.dev>
In-Reply-To: <24537@nixpkgs.nixlore.dev>
References: <24537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24537/commits/93aaaf755b5b7ce4461406dbde8b2d2ece8edd96
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #24517
---
 doc/languages-frameworks/python.md | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/doc/languages-frameworks/python.md b/doc/languages-frameworks/python.md
index da7706726b4c..1cc89370e11d 100644
--- a/doc/languages-frameworks/python.md
+++ b/doc/languages-frameworks/python.md
@@ -598,7 +598,11 @@ specified packages in its path.
 
 The `python.withPackages` function provides a simpler interface to the `python.buildEnv` functionality.
 It takes a function as an argument that is passed the set of python packages and returns the list
-of the packages to be included in the environment. Using the `withPackages` function, the previous
+of the packages to be included in the environment. It does not set `ignoreCollisions = true` or
+`postBuild` and should not be used with Python 2 due to collisions between `__init__.py` files in
+namespace packages.
+
+Using the `withPackages` function, the previous
 example for the Pyramid Web Framework environment can be written like this:
 ```nix
 with import <nixpkgs> {};
@@ -625,9 +629,6 @@ with import <nixpkgs> {};
 (python33.withPackages (ps: [ps.numpy ps.requests2])).env
 ```
 
-In contrast to `python.buildEnv`, `python.withPackages` does not support the more advanced options
-such as `ignoreCollisions = true` or `postBuild`. If you need them, you have to use `python.buildEnv`.
-
 ### Development mode
 
 Development or editable mode is supported. To develop Python packages
