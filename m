From: "Avery Glitch" <averymeath@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fixed a syntax error in the buildFHSChrootEnv example. Also, fixed the manual.xml so it actually builds.
Date: Thu, 17 Dec 2015 10:56:45 +0000
Message-ID: <11777.patch.b72bcd1e327c@nixpkgs.nixlore.dev>
In-Reply-To: <11777@nixpkgs.nixlore.dev>
References: <11777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11777/commits/b72bcd1e327c93df191b9d26f4f58e550c2c6d40
X-GitHub-Login: AveryLychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/functions.xml | 2 +-
 doc/manual.xml    | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/functions.xml b/doc/functions.xml
index e2bc751e1402..7f40ba33cd4a 100644
--- a/doc/functions.xml
+++ b/doc/functions.xml
@@ -277,7 +277,7 @@ c = lib.makeOverridable f { a = 1; b = 2; }</programlisting>
   multiPkgs = pkgs: (with pkgs;
     [ udev
       alsaLib
-    ]) ++ (with [];
+    ]);
   runScript = "bash";
 }).env
 ]]></programlisting>
diff --git a/doc/manual.xml b/doc/manual.xml
index 1f1f50f75fb6..3ffe7fbb068a 100644
--- a/doc/manual.xml
+++ b/doc/manual.xml
@@ -12,7 +12,7 @@
   <xi:include href="introduction.xml" />
   <xi:include href="quick-start.xml" />
   <xi:include href="stdenv.xml" />
-  <xi:include href="packageconfig.xml" />
+  <xi:include href="configuration.xml" />
   <xi:include href="functions.xml" />
   <xi:include href="meta.xml" />
   <xi:include href="language-support.xml" />
