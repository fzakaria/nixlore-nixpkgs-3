From: "Ricardo Ardissone" <ricardo.ardissone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/29] goPackages.go-multihash: init at e8d2374934f16a971d1e94a864514a21ac74bf7f
Date: Thu, 02 Jun 2016 00:12:03 +0000
Message-ID: <15914.patch.77c7191415de@nixpkgs.nixlore.dev>
In-Reply-To: <15914@nixpkgs.nixlore.dev>
References: <15914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15914/commits/77c7191415de4e2deaff2d481e827ab5f4791a2b
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/go-packages.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index 124f05df495b..9f3061f27742 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -2359,6 +2359,14 @@ let
     propagatedBuildInputs = [ missinggo-nofilesystem sync envpprof ];
   };
 
+  go-multihash = buildFromGitHub rec {
+    rev    = "e8d2374934f16a971d1e94a864514a21ac74bf7f";
+    owner  = "jbenet";
+    repo   = "go-multihash";
+    sha256 = "1hlzgmjszn8mfvn848jbnpsvccm9g3m42saavgbh48qdryraqscp";
+    propagatedBuildInputs = [ crypto go-base58 ];
+  };
+
   go-random = buildFromGitHub rec {
     rev    = "384f606e91f542a98e779e652eed88051618f0f7";
     owner  = "jbenet";
