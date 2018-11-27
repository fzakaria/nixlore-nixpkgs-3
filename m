From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python37Packages.docutils: fix on darwin
Date: Tue, 27 Nov 2018 19:14:43 +0000
Message-ID: <51135.patch.debf23b18cde@nixpkgs.nixlore.dev>
In-Reply-To: <51135@nixpkgs.nixlore.dev>
References: <51135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51135/commits/debf23b18cde43cf566041f62e0bdff4b9c22ae6
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/docutils/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/docutils/default.nix b/pkgs/development/python-modules/docutils/default.nix
index c31cfceebbaa..6bed23eae2a6 100644
--- a/pkgs/development/python-modules/docutils/default.nix
+++ b/pkgs/development/python-modules/docutils/default.nix
@@ -14,6 +14,11 @@ buildPythonPackage rec {
     sha256 = "0x22fs3pdmr42kvz6c654756wja305qv6cx1zbhwlagvxgr4xrji";
   };
 
+  # Fix checkPhase on Darwin
+  # Otherwise it fails with  "ValueError: unknown locale: UTF-8"
+  # https://bugs.python.org/issue18378
+  LC_CTYPE = "en_US.UTF-8";
+
   checkPhase = if isPy3k then ''
     ${python.interpreter} test3/alltests.py
   '' else ''
