From: "vi" <me@vikramverma.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ZNC: added "privmsg" module.
Date: Fri, 16 Jan 2015 21:12:15 +0000
Message-ID: <5808.patch.d47bec44e688@nixpkgs.nixlore.dev>
In-Reply-To: <5808@nixpkgs.nixlore.dev>
References: <5808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5808/commits/d47bec44e688bc3aff9094ab13e5956f3d7588a8
X-GitHub-Login: fmap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/znc/modules.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/applications/networking/znc/modules.nix b/pkgs/applications/networking/znc/modules.nix
index 478900bae4c9..9836d1fbb3b3 100644
--- a/pkgs/applications/networking/znc/modules.nix
+++ b/pkgs/applications/networking/znc/modules.nix
@@ -53,4 +53,21 @@ in rec {
     };
   };
 
+  privmsg = zncDerivation rec {
+    name        = "znc-privmsg-c9f98690be";
+    module_name = "privmsg";
+
+    src = fetchgit {
+      url    = meta.repositories.git;
+      rev    = "c9f98690beb4e3a7681468d5421ff11dc8e1ee8b";
+      sha256 = "dfeb28878b12b98141ab204191288cb4c3f7df153a01391ebf6ed6a32007247f";
+    };
+
+    meta = {
+      description = "ZNC privmsg module";
+      homepage = https://github.com/kylef/znc-contrib;
+      repositories.git = https://github.com/kylef/znc-contrib.git;
+    };
+  };
+
 }
