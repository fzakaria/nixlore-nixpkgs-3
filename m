From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] beegfs/nixos-test: Allow unfree packages in test
Date: Mon, 12 Mar 2018 00:16:30 +0000
Message-ID: <36836.patch.4ed33dbb7fdc@nixpkgs.nixlore.dev>
In-Reply-To: <36836@nixpkgs.nixlore.dev>
References: <36836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36836/commits/4ed33dbb7fdc9e9c5a0b55ca43fec5b530a7477a
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/beegfs.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/beegfs.nix b/nixos/tests/beegfs.nix
index 433910feafe3..174bbd9c2d92 100644
--- a/nixos/tests/beegfs.nix
+++ b/nixos/tests/beegfs.nix
@@ -28,6 +28,7 @@ let
       text = "ThisIsALousySecret";
       mode = "0600";
     };
+    nixpkgs.config.allowUnfree = true;
   };
 
 
@@ -62,6 +63,7 @@ let
         storeDir = "/data";
       };
     };
+    nixpkgs.config.allowUnfree = true;
   };
 
 in
