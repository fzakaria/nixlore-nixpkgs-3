From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jello-lang: skip python metadata check
Date: Sun, 27 Dec 2026 13:56:00 +0000
Message-ID: <608060.patch.b62efa69ae44@nixpkgs.nixlore.dev>
In-Reply-To: <608060@nixpkgs.nixlore.dev>
References: <608060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608060/commits/b62efa69ae44a7be429096f234feccfb088f5510
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jello-lang/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/je/jello-lang/package.nix b/pkgs/by-name/je/jello-lang/package.nix
index ebfce180e42f..8d8ce37b9dfa 100644
--- a/pkgs/by-name/je/jello-lang/package.nix
+++ b/pkgs/by-name/je/jello-lang/package.nix
@@ -44,6 +44,9 @@ python3Packages.buildPythonApplication {
     (lib.makeBinPath [ jellyfish ])
   ];
 
+  # package name does not match to avoid colliding with the existing jello package
+  dontCheckPythonMetadata = true;
+
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
   meta = {
