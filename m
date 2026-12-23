From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] gitlab-release-cli: enable structuredAttrs
Date: Wed, 23 Dec 2026 17:56:30 +0000
Message-ID: <606561.patch.410a4ddf2a08@nixpkgs.nixlore.dev>
In-Reply-To: <606561@nixpkgs.nixlore.dev>
References: <606561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606561/commits/410a4ddf2a083b379fbee058dea6d7d911f5d245
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitlab-release-cli/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/gitlab-release-cli/package.nix b/pkgs/by-name/gi/gitlab-release-cli/package.nix
index 0158f6b25078..0c3e27762de9 100644
--- a/pkgs/by-name/gi/gitlab-release-cli/package.nix
+++ b/pkgs/by-name/gi/gitlab-release-cli/package.nix
@@ -20,9 +20,11 @@ buildGoModule (finalAttrs: {
 
   checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
     # Skip failing test
-    "-skip TestHTTPSCustomCA"
+    "-skip=TestHTTPSCustomCA"
   ];
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Toolset to create, retrieve and update releases on GitLab";
     homepage = "https://gitlab.com/gitlab-org/release-cli";
