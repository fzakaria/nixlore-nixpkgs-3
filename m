From: "Konrad Borowski" <konrad@borowski.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt512.qtbase: add patch for CVE-2019-18281
Date: Wed, 20 Nov 2019 08:32:01 +0000
Message-ID: <73805.patch.30fc722f76f3@nixpkgs.nixlore.dev>
In-Reply-To: <73805@nixpkgs.nixlore.dev>
References: <73805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73805/commits/30fc722f76f33f70bb0aa48ef245e509c05d32d4
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/5.12/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/qt-5/5.12/default.nix b/pkgs/development/libraries/qt-5/5.12/default.nix
index 66d835999a50..26ce9657a37d 100644
--- a/pkgs/development/libraries/qt-5/5.12/default.nix
+++ b/pkgs/development/libraries/qt-5/5.12/default.nix
@@ -54,6 +54,11 @@ let
       ./qtbase.patch
       ./qtbase-fixguicmake.patch
       ./qtbase-trayicons.patch # can be removed with 5.12.4 or 5.13
+      (fetchpatch {
+        name = "CVE-2019-18281.patch";
+        url = "https://github.com/qt/qtbase/commit/1232205e32464d90e871f39eb1e14fcf9b78a163.patch";
+        sha256 = "1xfw3p94k7j8bly4rcfrlad2qaz7144q0fjmqsaib1c2927kcsfz";
+      })
     ];
     qtdeclarative = [ ./qtdeclarative.patch ];
     qtscript = [ ./qtscript.patch ];
