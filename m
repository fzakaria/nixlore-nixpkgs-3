From: "taku0" <mxxouy6x3m_github@tatapa.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] licenses: add GPLv2.0 only + classpath exception
Date: Sat, 22 Dec 2018 09:33:23 +0000
Message-ID: <52667.patch.b2f6d791a95c@nixpkgs.nixlore.dev>
In-Reply-To: <52667@nixpkgs.nixlore.dev>
References: <52667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52667/commits/b2f6d791a95c248071c1b1529b398d1e0ef05afd
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 66124646ee36eed857a402a833bcaab880263840)
Signed-off-by: Domen Kožar <domen@dev.si>
---
 lib/licenses.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index c76c6ed8d752..05580a887900 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -306,6 +306,12 @@ lib.mapAttrs (n: v: v // { shortName = n; }) rec {
     fullName = "GNU General Public License v2.0 only";
   };
 
+  gpl2Classpath = {
+    spdxId = "GPL-2.0-with-classpath-exception";
+    fullName = "GNU General Public License v2.0 only (with Classpath exception)";
+    url = https://fedoraproject.org/wiki/Licensing/GPL_Classpath_Exception;
+  };
+
   gpl2ClasspathPlus = {
     fullName = "GNU General Public License v2.0 or later (with Classpath exception)";
     url = https://fedoraproject.org/wiki/Licensing/GPL_Classpath_Exception;
