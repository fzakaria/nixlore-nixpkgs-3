From: "Mat Marini" <mat@marini.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kubie: add bash completion
Date: Tue, 28 Apr 2020 17:13:24 +0000
Message-ID: <86232.patch.b60ca2c21f17@nixpkgs.nixlore.dev>
In-Reply-To: <86232@nixpkgs.nixlore.dev>
References: <86232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86232/commits/b60ca2c21f17db2685f227d96f063eac21eabd6f
X-GitHub-Login: illiusdope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/kubie/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/tools/kubie/default.nix b/pkgs/development/tools/kubie/default.nix
index 2d7460b59af7..de45ff50c030 100644
--- a/pkgs/development/tools/kubie/default.nix
+++ b/pkgs/development/tools/kubie/default.nix
@@ -15,6 +15,11 @@ buildRustPackage rec {
 
   cargoSha256 = "0mish7wqwq5ynl98n6swdn5i6mg62aih5rfykbl3wx39b468n481";
 
+  installPhase = ''
+    mkdir -p $out/share/bash-completion/completions
+    cp -v ${src}/completion/kubie.bash $out/share/bash-completion/completions/kubie
+  '';
+
   meta = with stdenv.lib; {
     description =
       "Shell independent context and namespace switcher for kubectl";
