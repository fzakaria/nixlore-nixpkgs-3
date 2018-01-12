From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python.pkgs.aenum: glibcLocales are only during check required
Date: Fri, 12 Jan 2018 20:39:40 +0000
Message-ID: <33805.patch.d78a0884b4fe@nixpkgs.nixlore.dev>
In-Reply-To: <33805@nixpkgs.nixlore.dev>
References: <33805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33805/commits/d78a0884b4fed169bc912c4d59dc01b45dbc88a3
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aenum/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aenum/default.nix b/pkgs/development/python-modules/aenum/default.nix
index b3300486a588..466c20e19ca5 100644
--- a/pkgs/development/python-modules/aenum/default.nix
+++ b/pkgs/development/python-modules/aenum/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage rec {
 
   # For Python 3, locale has to be set to en_US.UTF-8 for
   # tests to pass
-  buildInputs = if isPy3k then [ glibcLocales ] else [];
+  checkInputs = if isPy3k then [ glibcLocales ] else [];
 
   checkPhase = ''
   runHook preCheck
