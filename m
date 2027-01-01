From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] picocrypt-ng: fix build with go 1.27
Date: Fri, 01 Jan 2027 09:52:50 +0000
Message-ID: <610097.patch.236331701879@nixpkgs.nixlore.dev>
In-Reply-To: <610097@nixpkgs.nixlore.dev>
References: <610097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610097/commits/2363317018791791244b17ba0e0e603a99064176
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 797a2fed0f17aa5e3cf97abdde1cdce2d476c88d)
---
 pkgs/by-name/pi/picocrypt-ng/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/picocrypt-ng/package.nix b/pkgs/by-name/pi/picocrypt-ng/package.nix
index 026dbbad8989..e88f32c819b2 100644
--- a/pkgs/by-name/pi/picocrypt-ng/package.nix
+++ b/pkgs/by-name/pi/picocrypt-ng/package.nix
@@ -51,12 +51,15 @@ buildGoModule (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
-  # git ls-files doesn't work as source is not a git repo
   checkFlags =
     let
       skippedTests = [
+        # git ls-files doesn't work as source is not a git repo
         "TestOldVersionLiteralsAreAllowlisted"
         "TestLinuxAppIdentityContract"
+        # Go 1.27 changed DEFLATE output, so the generated ZIP no longer exceeds 1000:1.
+        # https://go.dev/doc/go1.27#compressflatepkgcompressflate
+        "TestUnpackRejectsHighlyCompressedFileAboveFloor"
       ];
     in
     [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
