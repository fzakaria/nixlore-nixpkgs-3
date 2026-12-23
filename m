From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/47] rekor-{cli,server}: enable structuredAttrs
Date: Wed, 23 Dec 2026 17:30:52 +0000
Message-ID: <606552.patch.cb41a22bcf43@nixpkgs.nixlore.dev>
In-Reply-To: <606552@nixpkgs.nixlore.dev>
References: <606552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606552/commits/cb41a22bcf43292423537623af96ca39662f4b7b
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/rekor/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/rekor/default.nix b/pkgs/tools/security/rekor/default.nix
index a667ee46e27b..0d1fd5e7aa66 100644
--- a/pkgs/tools/security/rekor/default.nix
+++ b/pkgs/tools/security/rekor/default.nix
@@ -49,8 +49,8 @@ let
 
       # ldflags based on metadata from git and source
       preBuild = ''
-        ldflags+=" -X sigs.k8s.io/release-utils/version.gitCommit=$(cat COMMIT)"
-        ldflags+=" -X sigs.k8s.io/release-utils/version.buildDate=$(cat SOURCE_DATE_EPOCH)"
+        ldflags+=("-X sigs.k8s.io/release-utils/version.gitCommit=$(cat COMMIT)")
+        ldflags+=("-X sigs.k8s.io/release-utils/version.buildDate=$(cat SOURCE_DATE_EPOCH)")
       '';
 
       postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
@@ -60,6 +60,8 @@ let
           --zsh <($out/bin/${pname} completion zsh)
       '';
 
+      __structuredAttrs = true;
+
       meta = {
         inherit description;
         homepage = "https://github.com/sigstore/rekor";
