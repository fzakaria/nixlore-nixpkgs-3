From: "8084" <klntsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] added: note about missing guide platforms = unix
Date: Wed, 09 Jan 2019 22:30:23 +0000
Message-ID: <53717.patch.2f7e447ec923@nixpkgs.nixlore.dev>
In-Reply-To: <53717@nixpkgs.nixlore.dev>
References: <53717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53717/commits/2f7e447ec923d524f030457ffbbe6bb4f1c08054
X-GitHub-Login: klntsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/soulseek/nicotine-plus/default.nix          | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/soulseek/nicotine-plus/default.nix b/pkgs/applications/networking/soulseek/nicotine-plus/default.nix
index ab2270c43b84..32456c79ddb1 100644
--- a/pkgs/applications/networking/soulseek/nicotine-plus/default.nix
+++ b/pkgs/applications/networking/soulseek/nicotine-plus/default.nix
@@ -42,6 +42,11 @@ python27Packages.buildPythonApplication rec {
     homepage = https://www.nicotine-plus.org;
     license = licenses.gpl3;
     maintainers = with maintainers; [ klntsky ];
-    platforms = platforms.all;
+    platforms = platforms.unix;
   };
 }
+
+# Known problems:
+#
+# - Offline guide does not work because of hardcoded path.
+#   see pynicotine/gtkgui/frame.py
