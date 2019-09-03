From: "Ingolf Wagner" <contact@ingolf-wagner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terranix: init at 2.1.1
Date: Tue, 03 Sep 2019 17:40:24 +0000
Message-ID: <68019.patch.c86e062ec045@nixpkgs.nixlore.dev>
In-Reply-To: <68019@nixpkgs.nixlore.dev>
References: <68019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68019/commits/c86e062ec045a460a16e5ed8178009a7e5e0ee38
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5045c8894f24..28fb05e121dc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24391,6 +24391,12 @@ in
 
   terragrunt = callPackage ../applications/networking/cluster/terragrunt {};
 
+  terranix = callPackage (super.fetchgit {
+    url = "https://github.com/mrVanDalo/terranix.git";
+    rev = "6097722f3a94972a92d810f3a707351cd425a4be";
+    sha256 = "1d8w82mvgflmscvq133pz9ynr79cgd5qjggng85byk8axj6fg6jw";
+  }) { };
+
   tilt = callPackage ../applications/networking/cluster/tilt {};
 
   tetex = callPackage ../tools/typesetting/tex/tetex { libpng = libpng12; };
