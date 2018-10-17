From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] lib/systems: add uname attrs
Date: Wed, 17 Oct 2018 03:00:54 +0000
Message-ID: <48602.patch.0e0894c37d39@nixpkgs.nixlore.dev>
In-Reply-To: <48602@nixpkgs.nixlore.dev>
References: <48602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48602/commits/0e0894c37d398c9c0fe8bf52815c7cef127ac583
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/default.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 5eacc9eb23e1..6c6ce5c6ef62 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -46,6 +46,24 @@ rec {
       # Misc boolean options
       useAndroidPrebuilt = false;
       useiOSPrebuilt = false;
+
+      # Output from uname
+      uname = {
+        # uname -s
+        system = if final.isLinux then "Linux"
+                 else if final.isDarwin then "Darwin"
+                 else if final.isWindows then "Windows"
+                 else if final.isFreeBSD then "FreeBSD"
+                 else if final.isNetBSD then "NetBSD"
+                 else if final.isOpenBSD then "OpenBSD"
+                 else null;
+
+         # uname -p
+         processor = final.parsed.cpu.name;
+
+         # uname -r
+         release = null;
+      };
     } // mapAttrs (n: v: v final.parsed) inspect.predicates
       // args;
   in assert final.useAndroidPrebuilt -> final.isAndroid;
