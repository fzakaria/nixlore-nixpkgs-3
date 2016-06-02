From: "Ricardo Ardissone" <ricardo.ardissone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/29] goPackages.utp: init at d7ad5aff2b8a5fa415d1c1ed00b71cfd8b4c69e0
Date: Thu, 02 Jun 2016 00:12:02 +0000
Message-ID: <15914.patch.ecb767c80305@nixpkgs.nixlore.dev>
In-Reply-To: <15914@nixpkgs.nixlore.dev>
References: <15914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15914/commits/ecb767c8030562c0dfbe910d368b8558fd5fcfad
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/go-packages.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index 4adb49395a47..124f05df495b 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -2351,6 +2351,14 @@ let
     sha256 = "0cnq8k3aiq3i4038g1z7rfxbfw6awcz2nig69fmfd9y76czzd81c";
   };
 
+  utp = buildFromGitHub rec {
+    rev    = "d7ad5aff2b8a5fa415d1c1ed00b71cfd8b4c69e0";
+    owner  = "anacrolix";
+    repo   = "utp";
+    sha256 = "07piwfny3b4prxf2shc512ai0qmrmrj839lbza9clhgcmj1a75d7";
+    propagatedBuildInputs = [ missinggo-nofilesystem sync envpprof ];
+  };
+
   go-random = buildFromGitHub rec {
     rev    = "384f606e91f542a98e779e652eed88051618f0f7";
     owner  = "jbenet";
