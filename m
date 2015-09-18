From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] go-bindata-assetfs: init at d5cac425555ca5cf00694df246e04f05e6a55150
Date: Fri, 18 Sep 2015 18:36:05 +0000
Message-ID: <9923.patch.1fb60883c5e7@nixpkgs.nixlore.dev>
In-Reply-To: <9923@nixpkgs.nixlore.dev>
References: <9923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9923/commits/1fb60883c5e7c7c230891c0419ef5f6f819e69f4
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/go-packages.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index 6264a6fb4fa5..dadade799f83 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -989,6 +989,22 @@ let
     };
   };
 
+  go-bindata-assetfs = buildFromGitHub {
+    rev     = "d5cac425555ca5cf00694df246e04f05e6a55150";
+    owner   = "elazarl";
+    repo    = "go-bindata-assetfs";
+    sha256  = "636ce247ff6f85c14f38a421f46662fa77bdc29762692e1f72b3cd1f9d7a1d17";
+
+    date = "2015-08-13";
+
+    meta = {
+      description = "Serves embedded files from jteeuwen/go-bindata with net/http";
+      homepage = "https://github.com/elazarl/go-bindata-assetfs";
+      maintainers = with lib.maintainers; [ matthiasbeyer ];
+      license = licenses.bsd2;
+    };
+  };
+
   pmylund.go-cache = buildGoPackage rec {
     rev = "93d85800f2fa6bd0a739e7bd612bfa3bc008b72d";
     name = "go-cache-${stdenv.lib.strings.substring 0 7 rev}";
