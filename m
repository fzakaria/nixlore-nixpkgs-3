From: "Luis Hebendanz" <luis.nixos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Added pname
Date: Tue, 09 Oct 2018 20:27:28 +0000
Message-ID: <48120.patch.f0ff0c9313a0@nixpkgs.nixlore.dev>
In-Reply-To: <48120@nixpkgs.nixlore.dev>
References: <48120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48120/commits/f0ff0c9313a01893fc707110a312b97fc629f1c1
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/rmount/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/filesystems/rmount/default.nix b/pkgs/tools/filesystems/rmount/default.nix
index 3fc1500b93ca..a30e1e3b853d 100644
--- a/pkgs/tools/filesystems/rmount/default.nix
+++ b/pkgs/tools/filesystems/rmount/default.nix
@@ -1,12 +1,13 @@
 { stdenv, nmap, jq, cifs-utils, sshfs, fetchFromGitHub, makeWrapper }:
 
 stdenv.mkDerivation rec {
-  name    = "rmount-${version}";
+
+  pname   = "rmount";
   version = "1.0.1";
-  rev = "v${version}";
+  name    = "rmount-${version}";
 
-  src = fetchFromGitHub {
-    inherit rev;
+  src = fetchFromGitHub rec {
+    rev = "v${version}";
     owner="Luis-Hebendanz";
     repo="rmount";
     sha256 = "1wjmfvbsq3126z51f2ivj85cjmkrzdm2acqsiyqs57qga2g6w5p9";
