From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] qt6.qttranslations: add optional python3 to build closure
Date: Sun, 09 Aug 2026 12:12:20 +0000
Message-ID: <550761.patch.a60a7ded7bce@nixpkgs.nixlore.dev>
In-Reply-To: <550761@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761/commits/a60a7ded7bcee3898666e22fbefec7aab0144fbd
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809121220.5--xADhYp3q0WEhX3mnx8d9Zu9r7QabzfbyghMASB3s@z>

---
 .../development/libraries/qt-6/modules/qttranslations.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qttranslations.nix b/pkgs/development/libraries/qt-6/modules/qttranslations.nix
index b607362023cd..db6028f25dd4 100644
--- a/pkgs/development/libraries/qt-6/modules/qttranslations.nix
+++ b/pkgs/development/libraries/qt-6/modules/qttranslations.nix
@@ -1,11 +1,17 @@
 {
   qtModule,
+  python3,
   qttools,
 }:
 
 qtModule {
   pname = "qttranslations";
-  nativeBuildInputs = [ qttools ];
+  nativeBuildInputs = [
+    qttools
+    # for translations/add_tika_to_ts.py, which generates the translations of
+    # the mimetype database; cmake only warns when it is missing
+    python3
+  ];
   separateDebugInfo = false;
   outputs = [ "out" ];
   allowedReferences = [ "out" ];
