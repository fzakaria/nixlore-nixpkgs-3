From: "Brandon Elam Barker" <beb82@cornell.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] coconut: minor fix for some builders
Date: Wed, 30 Jan 2019 16:47:38 +0000
Message-ID: <54952.patch.a08c3e517231@nixpkgs.nixlore.dev>
In-Reply-To: <54952@nixpkgs.nixlore.dev>
References: <54952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54952/commits/a08c3e517231ee381fb0bfc99dabdbf950275885
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/coconut/default.nix        | 2 +-
 pkgs/development/python-modules/prompt-toolkit/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/coconut/default.nix b/pkgs/development/python-modules/coconut/default.nix
index dbb726bbe58c..f7f3e516ec07 100644
--- a/pkgs/development/python-modules/coconut/default.nix
+++ b/pkgs/development/python-modules/coconut/default.nix
@@ -27,6 +27,6 @@ buildPythonPackage rec {
     homepage = "http://coconut-lang.org";
     license = "Apache-2.0";
     description = "Simple, elegant, Pythonic functional programming.";
-    maintainers = with lib.maintainers; [ bbarker ];
+    maintainers = with stdenv.lib.maintainers; [ bbarker ];
   };
 }
\ No newline at end of file
diff --git a/pkgs/development/python-modules/prompt-toolkit/default.nix b/pkgs/development/python-modules/prompt-toolkit/default.nix
index 224b02189666..c991e983f106 100644
--- a/pkgs/development/python-modules/prompt-toolkit/default.nix
+++ b/pkgs/development/python-modules/prompt-toolkit/default.nix
@@ -23,6 +23,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/jonathanslenders/python-prompt-toolkit";
     license = "BSD-3-Clause";
     description = "Library for building powerful interactive command lines in Python";
-    maintainers = with lib.maintainers; [ bbarker ];
+    maintainers = with stdenv.lib.maintainers; [ bbarker ];
   };
 }
\ No newline at end of file
