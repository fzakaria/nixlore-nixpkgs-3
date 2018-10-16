From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] xi-core: install syntect-plugin, won't be discovered automatically
Date: Tue, 16 Oct 2018 22:19:44 +0000
Message-ID: <48593.patch.30fecaf416b5@nixpkgs.nixlore.dev>
In-Reply-To: <48593@nixpkgs.nixlore.dev>
References: <48593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48593/commits/30fecaf416b5bf928994ffc1dcc5a7ddbc70c1c3
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/xi/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/xi/default.nix b/pkgs/applications/editors/xi/default.nix
index 051dee048c21..a270572fba3e 100644
--- a/pkgs/applications/editors/xi/default.nix
+++ b/pkgs/applications/editors/xi/default.nix
@@ -20,9 +20,9 @@ let
 
       cargoSha256 = "078cwlqdafa8mna2kmg9zbs4sd3g8dl07x9xqnmzswqgq8ds0fkk";
 
-      #postInstall = ''
-      #  make -C syntect-plugin install
-      #'';
+      postInstall = ''
+        make -C syntect-plugin install XI_PLUGIN_DIR=$out/share/xi/plugins
+      '';
 
       meta = with lib; {
         description = "A modern editor with a backend written in Rust";
