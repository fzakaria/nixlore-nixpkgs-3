From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] xi-editor: create syntect "output" (symlink) so can be target of gcroot
Date: Tue, 16 Oct 2018 22:19:45 +0000
Message-ID: <48593.patch.76c723075bf4@nixpkgs.nixlore.dev>
In-Reply-To: <48593@nixpkgs.nixlore.dev>
References: <48593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48593/commits/76c723075bf4ab638e965f31fcbe69012e5ca297
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

$ mkdir -p ~/.config/xi/plugins
$ nix build nixpkgs.xi-core.syntect -o ~/.config/xi/plugins/xi

Creates 'xi-syntect' link, producing working syntax highlighting!
(so far only seen it working in kod using rust source, not sure)
---
 pkgs/applications/editors/xi/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/xi/default.nix b/pkgs/applications/editors/xi/default.nix
index a270572fba3e..b1614678e3f7 100644
--- a/pkgs/applications/editors/xi/default.nix
+++ b/pkgs/applications/editors/xi/default.nix
@@ -22,8 +22,11 @@ let
 
       postInstall = ''
         make -C syntect-plugin install XI_PLUGIN_DIR=$out/share/xi/plugins
+        ln -vrs $out/share/xi/plugins/syntect $syntect
       '';
 
+      outputs = [ "out" "syntect" ];
+
       meta = with lib; {
         description = "A modern editor with a backend written in Rust";
         homepage = https://github.com/xi-editor/xi-editor;
