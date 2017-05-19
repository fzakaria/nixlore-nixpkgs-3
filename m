From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] passopolis: fix python build script shebang
Date: Fri, 19 May 2017 03:09:49 +0000
Message-ID: <25907.patch.3f2c22ac8098@nixpkgs.nixlore.dev>
In-Reply-To: <25907@nixpkgs.nixlore.dev>
References: <25907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25907/commits/3f2c22ac8098f5f9ea8ee3bf48c86e353a3731d9
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/passopolis/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/passopolis/default.nix b/pkgs/servers/passopolis/default.nix
index 248cc8f799c2..bcfe02d883ea 100644
--- a/pkgs/servers/passopolis/default.nix
+++ b/pkgs/servers/passopolis/default.nix
@@ -15,6 +15,10 @@ in antBuild {
   buildInputs = [ git python ];
   antTargets = [ "jar" ];
 
+  postPatch = ''
+    patchShebangs .
+  '';
+
   meta = {
     homepage = "https://github.com/WeAreWizards/passopolis-server";
     description = "A well-designed, well-functioning and secure secret manager.";
