From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/30] metasploit: pin to ruby 3.4
Date: Wed, 03 Jun 2026 06:03:59 +0000
Message-ID: <527421.patch.f994d6cc9b3a@nixpkgs.nixlore.dev>
In-Reply-To: <527421@nixpkgs.nixlore.dev>
References: <527421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527421/commits/f994d6cc9b3a13538b74f7d9f480643859a80178
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/metasploit/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/me/metasploit/package.nix b/pkgs/by-name/me/metasploit/package.nix
index 8a142de32483..55b27a9116c3 100644
--- a/pkgs/by-name/me/metasploit/package.nix
+++ b/pkgs/by-name/me/metasploit/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   makeWrapper,
-  ruby,
+  ruby_3_4,
   bundlerEnv,
   testers,
   python3,
@@ -11,7 +11,7 @@
 
 let
   env = bundlerEnv {
-    inherit ruby;
+    ruby = ruby_3_4;
     name = "metasploit-bundler-env";
     gemdir = ./.;
   };
@@ -64,15 +64,15 @@ stdenv.mkDerivation (finalAttrs: {
       cd $out/share/msf/
       for i in msf*; do
         makeWrapper ${env}/bin/bundle $out/bin/$i \
-          --add-flags "exec ${ruby}/bin/ruby $out/share/msf/$i"
+          --add-flags "exec ${ruby_3_4}/bin/ruby $out/share/msf/$i"
       done
     )
 
     makeWrapper ${env}/bin/bundle $out/bin/msf-pattern_create \
-      --add-flags "exec ${ruby}/bin/ruby $out/share/msf/tools/exploit/pattern_create.rb"
+      --add-flags "exec ${ruby_3_4}/bin/ruby $out/share/msf/tools/exploit/pattern_create.rb"
 
     makeWrapper ${env}/bin/bundle $out/bin/msf-pattern_offset \
-      --add-flags "exec ${ruby}/bin/ruby $out/share/msf/tools/exploit/pattern_offset.rb"
+      --add-flags "exec ${ruby_3_4}/bin/ruby $out/share/msf/tools/exploit/pattern_offset.rb"
 
     runHook postInstall
   '';
