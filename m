From: "Justin Gerhardt" <justin@gerhardt.link>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.powerline: Added file binding
Date: Tue, 05 May 2020 03:56:51 +0000
Message-ID: <86874.patch.7208fa18dce7@nixpkgs.nixlore.dev>
In-Reply-To: <86874@nixpkgs.nixlore.dev>
References: <86874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86874/commits/7208fa18dce7f95b2df6690ea4553efbfb8124bf
X-GitHub-Login: justin-gerhardt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/powerline/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/powerline/default.nix b/pkgs/development/python-modules/powerline/default.nix
index 098ad5300848..3c4c6ae4ec7d 100644
--- a/pkgs/development/python-modules/powerline/default.nix
+++ b/pkgs/development/python-modules/powerline/default.nix
@@ -37,6 +37,10 @@ buildPythonPackage rec {
 
     install -dm755 "$out/share/tmux"
     install -m644 "powerline/bindings/tmux/powerline.conf" "$out/share/tmux/powerline.conf"
+    
+    install -dm755 "$out/share/fish/vendor_functions.d"
+    install -m644 "powerline/bindings/fish/powerline-setup.fish" "$out/share/fish/vendor_functions.d/powerline-setup.fish"
+
     '';
 
   meta = {
