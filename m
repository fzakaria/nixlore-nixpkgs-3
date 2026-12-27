From: "Filip Jani" <54062667+fifal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ranger: revert pname to ranger, skip python metadata check instead
Date: Sun, 27 Dec 2026 20:35:35 +0000
Message-ID: <608207.patch.7fa67801dd8e@nixpkgs.nixlore.dev>
In-Reply-To: <608207@nixpkgs.nixlore.dev>
References: <608207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608207/commits/7fa67801dd8ea6c6aaabba8a725c3625838dca48
X-GitHub-Login: fifal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ranger/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/ranger/package.nix b/pkgs/by-name/ra/ranger/package.nix
index 8b92bc367ee7..52e116bbe1b2 100644
--- a/pkgs/by-name/ra/ranger/package.nix
+++ b/pkgs/by-name/ra/ranger/package.nix
@@ -18,7 +18,7 @@
 }:
 
 python3Packages.buildPythonApplication {
-  pname = "ranger-fm";
+  pname = "ranger";
   version = "1.9.4-unstable-2026-11-26";
   pyproject = true;
 
@@ -46,6 +46,9 @@ python3Packages.buildPythonApplication {
     pylint
   ];
 
+  # Upstream setup.py name is "ranger-fm", so the check will fail
+  dontCheckPythonMetadata = true;
+
   makeWrapperArgs = [
     "--prefix"
     "PATH"
