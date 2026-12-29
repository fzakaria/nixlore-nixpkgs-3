From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] brutalmaze: modernize
Date: Tue, 29 Dec 2026 10:23:50 +0000
Message-ID: <608869.patch.3fdd8082480d@nixpkgs.nixlore.dev>
In-Reply-To: <608869@nixpkgs.nixlore.dev>
References: <608869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608869/commits/3fdd8082480d63dda2416e47874a2458124d74d8
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229102350.lD9clXSYWT_plWdAerbqNJYBm2ATUaMJaU8C2yOLAWs@z>

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/br/brutalmaze/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/br/brutalmaze/package.nix b/pkgs/by-name/br/brutalmaze/package.nix
index 19baac3b3f56..05f138570e6e 100644
--- a/pkgs/by-name/br/brutalmaze/package.nix
+++ b/pkgs/by-name/br/brutalmaze/package.nix
@@ -21,11 +21,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
       --replace-fail "pygame" "pygame-ce"
   '';
 
-  nativeBuildInputs = with python3Packages; [
+  build-system = with python3Packages; [
     flit-core_3
   ];
 
-  propagatedBuildInputs = with python3Packages; [
+  dependencies = with python3Packages; [
     loca
     palace
     pygame-ce
