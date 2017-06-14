From: "Michael Peyton Jones" <michaelpj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pandas: add 'which' dependency
Date: Wed, 14 Jun 2017 18:22:06 +0000
Message-ID: <26576.patch.cb97d684926d@nixpkgs.nixlore.dev>
In-Reply-To: <26576@nixpkgs.nixlore.dev>
References: <26576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26576/commits/cb97d684926d65f1bb2553565bf8d702196233b0
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pandas/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
index 0d3a2d2dd5c3..5fa39dc5db43 100644
--- a/pkgs/development/python-modules/pandas/default.nix
+++ b/pkgs/development/python-modules/pandas/default.nix
@@ -19,6 +19,7 @@
 , openpyxl
 , tables
 , xlwt
+, which
 , libcxx ? null
 }:
 
@@ -52,6 +53,7 @@ in buildPythonPackage rec {
     openpyxl
     tables
     xlwt
+    which # Used to test presence of executables
   ];
 
   # For OSX, we need to add a dependency on libcxx, which provides
