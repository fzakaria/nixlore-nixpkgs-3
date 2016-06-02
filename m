From: "Ricardo Ardissone" <ricardo.ardissone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/29] goPackages.go-multiaddr: init at f3dff105e44513821be8fbe91c89ef15eff1b4d4
Date: Thu, 02 Jun 2016 00:12:04 +0000
Message-ID: <15914.patch.00eb9420b640@nixpkgs.nixlore.dev>
In-Reply-To: <15914@nixpkgs.nixlore.dev>
References: <15914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15914/commits/00eb9420b640bbd2c4f0e8ca9b25e92d72179266
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/go-packages.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index 9f3061f27742..cb5263f450a4 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -2375,6 +2375,14 @@ let
     propagatedBuildInputs = [ go-humanize ];
   };
 
+  go-multiaddr = buildFromGitHub rec {
+    rev    = "f3dff105e44513821be8fbe91c89ef15eff1b4d4";
+    owner  = "jbenet";
+    repo   = "go-multiaddr";
+    sha256 = "0rz17cvhslspp2z8jbxah22kndqiq9zl8nlf14ng8hfxdfm1x4n7";
+    propagatedBuildInputs = [ go-multihash ];
+  };
+
   ipfs = buildFromGitHub{
     rev = "7070b4d878baad57dcc8da80080dd293aa46cabd";
     version = "2016-01-12";
