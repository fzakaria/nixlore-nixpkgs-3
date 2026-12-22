From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zipline: 4.8.4 -> 4.8.5
Date: Tue, 22 Dec 2026 01:25:43 +0000
Message-ID: <605799.patch.8d10a8e65418@nixpkgs.nixlore.dev>
In-Reply-To: <605799@nixpkgs.nixlore.dev>
References: <605799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605799/commits/8d10a8e654187cff26c11466daa4441deb6e521b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/zipline/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zi/zipline/package.nix b/pkgs/by-name/zi/zipline/package.nix
index 8f2368b8c41d..aed0824b728d 100644
--- a/pkgs/by-name/zi/zipline/package.nix
+++ b/pkgs/by-name/zi/zipline/package.nix
@@ -30,13 +30,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zipline";
-  version = "4.8.4";
+  version = "4.8.5";
 
   src = fetchFromGitHub {
     owner = "diced";
     repo = "zipline";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VVtLnqQmBXqPkrJaIbv90gLy9JRAd2vdeHv+uS0ESds=";
+    hash = "sha256-ZjI4OL90TMFKl0C0XDeYLTwAr6F8xd+FYEYdOAXaSfI=";
     leaveDotGit = true;
     postFetch = ''
       git -C $out rev-parse --short HEAD > $out/.git_head
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm';
     fetcherVersion = 3;
-    hash = "sha256-IZMvzB5J61PQzIR8BZi3nXXp1WwAoS598b/VzSLS52I=";
+    hash = "sha256-Lh6udIJd4hPjLbAB2rK7s9R8R4x+wExF5njj5AvVLU4=";
   };
 
   buildInputs = [
