From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] consul: revert to stable 0.5.2 rather than a snapshot
Date: Sat, 29 Aug 2015 20:49:54 +0000
Message-ID: <9536.patch.da81cad8f060@nixpkgs.nixlore.dev>
In-Reply-To: <9536@nixpkgs.nixlore.dev>
References: <9536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9536/commits/da81cad8f060d1cd4e76d243131494c8b25dd74a
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follup to #9515: It appears that Prometheus doesn't actually require an
unreleased version of Consul.
---
 pkgs/top-level/go-packages.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index c2159581b823..6b93b4ec2447 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -380,12 +380,12 @@ let
     sha256 = "0xmxy8ay0wzd307x7xba3rmigvr6rjlpfk9fmn6ir2nc97ifv3i0";
   };
 
-  consul = buildFromGitHub {
-    rev    = "4adc0b5c660919e3f21c9a60f567fd872b9e3d1e";
-    date   = "2015-08-27";
-    owner  = "hashicorp";
-    repo   = "consul";
-    sha256 = "1h4hbyr2c8yfmn5ijga5zx470mdplg231kbxbqfpvswrk69q89j3";
+  consul = buildFromGitHub rec {
+    rev = "v0.5.2";
+    date = rev;
+    owner = "hashicorp";
+    repo = "consul";
+    sha256 = "0p3lc1p346a5ipvkf15l94gn1ml3m7zz6bx0viark3hsv0a7iij7";
 
     buildInputs = [
       circbuf armon.go-metrics go-radix gomdb bolt consul-migrate go-checkpoint
