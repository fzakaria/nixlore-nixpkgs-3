From: "Ricardo Ardissone" <ricardo.ardissone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/29] goPackages.go-random:init at 384f606e91f542a98e779e652eed88051618f0f7
Date: Thu, 02 Jun 2016 00:12:01 +0000
Message-ID: <15914.patch.b508c298c038@nixpkgs.nixlore.dev>
In-Reply-To: <15914@nixpkgs.nixlore.dev>
References: <15914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15914/commits/b508c298c03889547458273520c635c94b8a594f
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/go-packages.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index 03293c6650dc..4adb49395a47 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -2351,6 +2351,14 @@ let
     sha256 = "0cnq8k3aiq3i4038g1z7rfxbfw6awcz2nig69fmfd9y76czzd81c";
   };
 
+  go-random = buildFromGitHub rec {
+    rev    = "384f606e91f542a98e779e652eed88051618f0f7";
+    owner  = "jbenet";
+    repo   = "go-random";
+    sha256 = "0gcshzl9n3apzc0jaxqrjsc038yfrzfyhpdqgbpcnajin83l2msa";
+    propagatedBuildInputs = [ go-humanize ];
+  };
+
   ipfs = buildFromGitHub{
     rev = "7070b4d878baad57dcc8da80080dd293aa46cabd";
     version = "2016-01-12";
