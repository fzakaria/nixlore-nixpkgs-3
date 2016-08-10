From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Print Nix install instructions only for current platform
Date: Wed, 10 Aug 2016 13:41:27 +0000
Message-ID: <17631.patch.f1fead5d521e@nixpkgs.nixlore.dev>
In-Reply-To: <17631@nixpkgs.nixlore.dev>
References: <17631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17631/commits/f1fead5d521e1f7bd63115c3b2423c705950d6b9
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 default.nix | 33 ++++++++++++++++++++-------------
 1 file changed, 20 insertions(+), 13 deletions(-)

diff --git a/default.nix b/default.nix
index 50d4be42237d..cd9b1a82f2b6 100644
--- a/default.nix
+++ b/default.nix
@@ -1,4 +1,22 @@
-let requiredVersion = import ./lib/minver.nix; in
+with builtins;
+
+let
+  requiredVersion = import ./lib/minver.nix;
+  platformPath = {
+    x86_64-linux = "/nix/store/mln2lswvkyx6x7j6pcx80cyf06fsc12m-nix-1.11.2";
+    i686-linux = "/nix/store/fpa7k4ra0jcy1jq3cig5738dmmqsqyjc-nix-1.11.2";
+    x86_64-darwin = "/nix/store/mcfhmajqw93xs4bgk55822gag11qs7yk-nix-1.11.2";
+  };
+  installMsg = if (hasAttr currentSystem platformPath) then ''
+    On your platform ${currentSystem}:
+
+      $ nix-env -i ${getAttr currentSystem platformPath}
+  '' else ''
+    Your platform ${currentSystem} doesn't have a binary cache. Please
+    reinstall Nix following instructions on http://nixos.org/nix/download.html
+  '';
+in
+
 
 if ! builtins ? nixVersion || builtins.compareVersions requiredVersion builtins.nixVersion == 1 then
 
@@ -7,18 +25,7 @@ if ! builtins ? nixVersion || builtins.compareVersions requiredVersion builtins.
   abort ''
   This version of Nixpkgs requires Nix >= ${requiredVersion}, please upgrade:
 
-  On x86_64-linux:
-
-    $ nix-env -i /nix/store/mln2lswvkyx6x7j6pcx80cyf06fsc12m-nix-1.11.2
-
-  On i686-linux:
-
-    $ nix-env -i /nix/store/fpa7k4ra0jcy1jq3cig5738dmmqsqyjc-nix-1.11.2
-
-  On x86_64-darwin:
-
-    $ nix-env -i /nix/store/mcfhmajqw93xs4bgk55822gag11qs7yk-nix-1.11.2
-  ''
+  ${installMsg}''
 
 else
 
