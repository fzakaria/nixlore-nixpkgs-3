From: "Slawomir Gonet" <slawek@otwiera.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove sqlite patch from sqlite-replication as it's incompatible
Date: Thu, 07 Nov 2019 19:49:47 +0000
Message-ID: <72997.patch.cd9a31586ae5@nixpkgs.nixlore.dev>
In-Reply-To: <72997@nixpkgs.nixlore.dev>
References: <72997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72997/commits/cd9a31586ae5c1c391d2b98438212dc89ed04be7
X-GitHub-Login: otwieracz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f614f8e87f99..4c45dcc61522 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13677,6 +13677,7 @@ in
       echo "D 2019-03-09T15:45:46" > manifest
       echo -n "8250984a368079bb1838d48d99f8c1a6282e00bc" > manifest.uuid
     '';
+    patches = [];
   });
 
   dqlite = callPackage ../development/libraries/dqlite { };
