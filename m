From: "Ricardo Ardissone" <ricardo.ardissone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/29] goPackages.tar-utils: init at beab27159606f5a7c978268dd1c3b12a0f1de8a7
Date: Thu, 02 Jun 2016 00:12:06 +0000
Message-ID: <15914.patch.5a5f6a4733b7@nixpkgs.nixlore.dev>
In-Reply-To: <15914@nixpkgs.nixlore.dev>
References: <15914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15914/commits/5a5f6a4733b73fe847b884b2e64e6b510897335c
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/go-packages.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index acafb4d6235b..33273b73910e 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -2391,6 +2391,13 @@ let
     propagatedBuildInputs = [ go-multihash ];
   };
 
+  tar-utils = buildFromGitHub rec {
+    rev    = "beab27159606f5a7c978268dd1c3b12a0f1de8a7";
+    owner  = "whyrusleeping";
+    repo   = "tar-utils";
+    sha256 = "07z4is00ridjp8c6cn68lkg1fz6ksj1q7f26g7ir7qx8mx10fj72";
+  };
+
   ipfs = buildFromGitHub{
     rev = "7070b4d878baad57dcc8da80080dd293aa46cabd";
     version = "2016-01-12";
