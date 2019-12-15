From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.Babel: Add odd ofborg workaround
Date: Sun, 15 Dec 2019 02:34:46 +0000
Message-ID: <75676.patch.ba568027f40f@nixpkgs.nixlore.dev>
In-Reply-To: <75676@nixpkgs.nixlore.dev>
References: <75676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75676/commits/ba568027f40f38d1d758e434e715642c863571e7
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/Babel/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/Babel/default.nix b/pkgs/development/python-modules/Babel/default.nix
index 7aa743c06b2a..683c94b5ed1c 100644
--- a/pkgs/development/python-modules/Babel/default.nix
+++ b/pkgs/development/python-modules/Babel/default.nix
@@ -22,6 +22,15 @@ buildPythonPackage rec {
     # https://github.com/NixOS/nixpkgs/issues/74904 (like above).
     && !(stdenv.hostPlatform.isMusl && !isPy3k);
 
+  # Without this, the build oddly fails on ofborg CI (but not on nh2's NixOS)
+  # when Python M 3 is used.
+  # Even more oddly, using `export LC_ALL="C.UTF-8"` (with quotes) makes it
+  # fail as well.
+  # See https://github.com/NixOS/nixpkgs/pull/75676#issuecomment-567289105
+  preCheck = if isPy3k then null else ''
+    export LC_ALL=C.UTF-8
+  '';
+
   meta = with lib; {
     homepage = http://babel.edgewall.org;
     description = "A collection of tools for internationalizing Python applications";
