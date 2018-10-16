From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] xi-editor: syntect-plugin disabled, can't install to XDG_CONFIG_HOME
Date: Tue, 16 Oct 2018 22:19:39 +0000
Message-ID: <48593.patch.250b5cf94c1e@nixpkgs.nixlore.dev>
In-Reply-To: <48593@nixpkgs.nixlore.dev>
References: <48593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48593/commits/250b5cf94c1e68e95da2a9981ee8b1e038175ae6
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if there's a place to put this that'll be automagically
discovered when needed, so skip for now.
---
 pkgs/applications/editors/xi/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/editors/xi/default.nix b/pkgs/applications/editors/xi/default.nix
index 0aaf4c8bbf7b..6c6dddfe62c5 100644
--- a/pkgs/applications/editors/xi/default.nix
+++ b/pkgs/applications/editors/xi/default.nix
@@ -20,6 +20,10 @@ let
 
       cargoSha256 = "078cwlqdafa8mna2kmg9zbs4sd3g8dl07x9xqnmzswqgq8ds0fkk";
 
+      #postInstall = ''
+      #  make -C syntect-plugin install
+      #'';
+
       meta = with lib; {
         description = "A modern editor with a backend written in Rust";
         homepage = https://github.com/xi-editor/xi-editor;
