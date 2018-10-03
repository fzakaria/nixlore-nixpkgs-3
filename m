From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opensm: use native shell to run autogen.sh
Date: Wed, 03 Oct 2018 11:01:54 +0000
Message-ID: <47732.patch.e6c947ad7065@nixpkgs.nixlore.dev>
In-Reply-To: <47732@nixpkgs.nixlore.dev>
References: <47732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47732/commits/e6c947ad7065eceb1a8c56563db1cb96d66d44f1
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/opensm/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/opensm/default.nix b/pkgs/tools/networking/opensm/default.nix
index 075ceff3555e..ea20306e26f2 100644
--- a/pkgs/tools/networking/opensm/default.nix
+++ b/pkgs/tools/networking/opensm/default.nix
@@ -15,7 +15,10 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ rdma-core ];
 
-  preConfigure = "bash ./autogen.sh";
+  preConfigure = ''
+    patchShebangs ./autogen.sh
+    ./autogen.sh
+  '';
 
   enableParallelBuilding = true;
 
