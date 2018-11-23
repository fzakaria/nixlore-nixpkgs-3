From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] wpscan: wrap executable with curl
Date: Fri, 23 Nov 2018 16:18:04 +0000
Message-ID: <50958.patch.b2ad334aebae@nixpkgs.nixlore.dev>
In-Reply-To: <50958@nixpkgs.nixlore.dev>
References: <50958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50958/commits/b2ad334aebae348805168ee1b0e1a8fdc576c137
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/wpscan/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/wpscan/default.nix b/pkgs/tools/security/wpscan/default.nix
index f9280753c71d..9049318c249d 100644
--- a/pkgs/tools/security/wpscan/default.nix
+++ b/pkgs/tools/security/wpscan/default.nix
@@ -1,10 +1,16 @@
-{ bundlerApp, lib }:
+{ bundlerApp, lib, makeWrapper, curl }:
 
 bundlerApp {
   pname = "wpscan";
   gemdir = ./.;
   exes = [ "wpscan" ];
 
+  buildInputs = [ makeWrapper ];
+  postBuild = ''
+    wrapProgram "$out/bin/wpscan" \
+      --prefix PATH : ${lib.makeBinPath [ curl ]}
+  '';
+
   meta = with lib; {
     description = "Black box WordPress vulnerability scanner";
     homepage    = https://wpscan.org/;
