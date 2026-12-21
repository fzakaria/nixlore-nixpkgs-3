From: "ZeikoFr" <54892453+ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xrdp: ignore release candidate tags in updateScript
Date: Mon, 21 Dec 2026 12:16:06 +0000
Message-ID: <605488.patch.c7057bf03ecd@nixpkgs.nixlore.dev>
In-Reply-To: <605488@nixpkgs.nixlore.dev>
References: <605488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605488/commits/c7057bf03ecda43cf9bfc119b613adce8bad95b5
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xr/xrdp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xr/xrdp/package.nix b/pkgs/by-name/xr/xrdp/package.nix
index d4359b519521..82160bb26cd8 100644
--- a/pkgs/by-name/xr/xrdp/package.nix
+++ b/pkgs/by-name/xr/xrdp/package.nix
@@ -188,7 +188,7 @@ let
           (gitUpdater {
             rev-prefix = "v";
             attrPath = "xrdp.src";
-            ignoredVersions = [ "beta" ];
+            ignoredVersions = "beta|rc";
           })
           {
             command = [
