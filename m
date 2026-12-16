From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] betterleaks: skip pre-release versions in updateScript
Date: Wed, 16 Dec 2026 09:12:30 +0000
Message-ID: <603118.patch.c4186508d263@nixpkgs.nixlore.dev>
In-Reply-To: <603118@nixpkgs.nixlore.dev>
References: <603118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603118/commits/c4186508d2637df83eb0df8f5666abaaaa443673
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just before v2, there were many RC tags such as v2.0.0-rc.23.
nix-update treats them as errors.
---
 pkgs/by-name/be/betterleaks/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/be/betterleaks/package.nix b/pkgs/by-name/be/betterleaks/package.nix
index 282f99f53e18..1004a8d06162 100644
--- a/pkgs/by-name/be/betterleaks/package.nix
+++ b/pkgs/by-name/be/betterleaks/package.nix
@@ -51,7 +51,9 @@ buildGoModule (finalAttrs: {
   versionCheckProgram = "${placeholder "out"}/bin/betterleaks";
   versionCheckProgramArg = "version";
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--use-github-releases" ];
+  };
 
   meta = {
     description = "Scan code for secrets";
