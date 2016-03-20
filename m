From: "Peter Hoeg" <peter@speartail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bash-completion: remove collision
Date: Sun, 20 Mar 2016 14:20:57 +0000
Message-ID: <14078.patch.fa0c2c08a27b@nixpkgs.nixlore.dev>
In-Reply-To: <14078@nixpkgs.nixlore.dev>
References: <14078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14078/commits/fa0c2c08a27b7f6eb9113ff17f38203d69c71997
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nmcli is already provided by network-manager
---
 pkgs/shells/bash-completion/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/shells/bash-completion/default.nix b/pkgs/shells/bash-completion/default.nix
index 39f7073fcbbf..6c7051c9c7a2 100644
--- a/pkgs/shells/bash-completion/default.nix
+++ b/pkgs/shells/bash-completion/default.nix
@@ -12,6 +12,11 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
+  # nmcli is included in the network-manager package
+  postInstall = ''
+    rm $out/share/bash-completion/completions/nmcli
+  '';
+
   meta = {
     homepage = "http://bash-completion.alioth.debian.org/";
     description = "Programmable completion for the bash shell";
