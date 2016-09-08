From: "Peter Pickford" <git@netremedies.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eclipse-rustdt: init at 0.6.2-master-160728
Date: Thu, 08 Sep 2016 09:51:51 +0000
Message-ID: <18427.patch.de0aedebc1a1@nixpkgs.nixlore.dev>
In-Reply-To: <18427@nixpkgs.nixlore.dev>
References: <18427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18427/commits/de0aedebc1a142d2453a96f7e6c4cb1c044b9179
X-GitHub-Login: ppickfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/eclipse/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/editors/eclipse/default.nix b/pkgs/applications/editors/eclipse/default.nix
index 776d771f9b0b..3788af30b631 100644
--- a/pkgs/applications/editors/eclipse/default.nix
+++ b/pkgs/applications/editors/eclipse/default.nix
@@ -438,6 +438,12 @@ rec {
         ln -s ${eclipse}/share $out/
       '';
 
+  eclipse-rustdt = with plugins; eclipseWithPlugins {
+    eclipse = eclipse-cpp-46;
+    jvmArgs = [ "-Xmx2048m" ];
+    plugins = [ rustdt ];
+  };
+
   plugins = callPackage ./plugins.nix { };
 
 }
