From: "Stig Palmquist" <stig@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] oq: fix build
Date: Sun, 10 May 2020 15:00:11 +0000
Message-ID: <87504.patch.6dbe177f297a@nixpkgs.nixlore.dev>
In-Reply-To: <87504@nixpkgs.nixlore.dev>
References: <87504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87504/commits/6dbe177f297ab9e9d78b1884358f4081bb74ddf9
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/oq/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/tools/oq/default.nix b/pkgs/development/tools/oq/default.nix
index 1fc839577c51..236cb8bead7f 100644
--- a/pkgs/development/tools/oq/default.nix
+++ b/pkgs/development/tools/oq/default.nix
@@ -14,8 +14,14 @@ crystal.buildCrystalPackage rec {
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [ jq libxml2 ];
 
+  format = "crystal";
   crystalBinaries.oq.src = "src/oq_cli.cr";
 
+  preCheck = ''
+    mkdir bin
+    cp oq bin/oq
+  '';
+
   postInstall = ''
     wrapProgram "$out/bin/oq" \
       --prefix PATH : "${lib.makeBinPath [ jq ]}"
