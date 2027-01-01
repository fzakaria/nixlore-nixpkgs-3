From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lazygit: __structuredAttrs, cleanup
Date: Fri, 01 Jan 2027 22:33:33 +0000
Message-ID: <610329.patch.c0c33da21291@nixpkgs.nixlore.dev>
In-Reply-To: <610329@nixpkgs.nixlore.dev>
References: <610329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610329/commits/c0c33da21291791054327b8e633e9ea86680cffc
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazygit/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/lazygit/package.nix b/pkgs/by-name/la/lazygit/package.nix
index 623535a064c5..85038fb08643 100644
--- a/pkgs/by-name/la/lazygit/package.nix
+++ b/pkgs/by-name/la/lazygit/package.nix
@@ -12,6 +12,8 @@ buildGoModule (finalAttrs: {
   pname = "lazygit";
   version = "0.69.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "jesseduffield";
     repo = "lazygit";
@@ -52,7 +54,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "Simple terminal UI for git commands";
     homepage = "https://github.com/jesseduffield/lazygit";
-    changelog = "https://github.com/jesseduffield/lazygit/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/jesseduffield/lazygit/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       ddogfoodd
