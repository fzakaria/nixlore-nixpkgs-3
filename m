From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] flatpak-builder-tools: remove unused derivationArgs
Date: Sun, 23 Aug 2026 12:55:33 +0000
Message-ID: <555734.patch.5b543a70bd5e@nixpkgs.nixlore.dev>
In-Reply-To: <555734@nixpkgs.nixlore.dev>
References: <555734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555734/commits/5b543a70bd5efda8b8b0132afa68eab95ee72153
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flatpak-builder-tools/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/fl/flatpak-builder-tools/package.nix b/pkgs/by-name/fl/flatpak-builder-tools/package.nix
index 34a13467645c..79af87677b3f 100644
--- a/pkgs/by-name/fl/flatpak-builder-tools/package.nix
+++ b/pkgs/by-name/fl/flatpak-builder-tools/package.nix
@@ -35,10 +35,6 @@ buildEnv {
 
   pathsToLink = [ "/bin" ];
 
-  derivationArgs = {
-    inherit src;
-  };
-
   passthru.updateScript = unstableGitUpdater { };
 
   meta = {
