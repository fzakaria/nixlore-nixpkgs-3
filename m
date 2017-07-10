From: =?utf-8?q?Ole_J=C3=B8rgen_Br=C3=B8nner?= <olejorgenb@yahoo.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nix-zsh-completions: add missing version to derivation name
Date: Mon, 10 Jul 2017 05:08:12 +0000
Message-ID: <27271.patch.22aebcf1e1dd@nixpkgs.nixlore.dev>
In-Reply-To: <27271@nixpkgs.nixlore.dev>
References: <27271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27271/commits/22aebcf1e1ddc5505b54b590b2ab93dc660216a5
X-GitHub-Login: olejorgenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/nix-zsh-completions/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/nix-zsh-completions/default.nix b/pkgs/shells/nix-zsh-completions/default.nix
index 46b3ce37b35f..1261a4429a4e 100644
--- a/pkgs/shells/nix-zsh-completions/default.nix
+++ b/pkgs/shells/nix-zsh-completions/default.nix
@@ -1,12 +1,16 @@
 { stdenv, fetchFromGitHub }:
 
+let
+  version = "0.3.1";
+in
+
 stdenv.mkDerivation rec {
-  name = "nix-zsh-completions";
+  name = "nix-zsh-completions-${version}";
 
   src = fetchFromGitHub {
     owner = "spwhitt";
     repo = "nix-zsh-completions";
-    rev = "0.3.1";
+    rev = "${version}";
     sha256 = "1sbc52f5818bcygljrji84dyvgw727x50m9v6qfrsdaji3zkqga1";
   };
 
