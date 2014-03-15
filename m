From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildPythonPackage: Add flag to inhibit passing of --old-and-unmanageable.
Date: Sat, 15 Mar 2014 00:28:50 +0000
Message-ID: <1956.patch.4b213363cbdc@nixpkgs.nixlore.dev>
In-Reply-To: <1956@nixpkgs.nixlore.dev>
References: <1956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1956/commits/4b213363cbdc467ef1324267e607ef6c5d1fa666
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/generic/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/generic/default.nix b/pkgs/development/python-modules/generic/default.nix
index d0234c29ed9a..97b5911e45ed 100644
--- a/pkgs/development/python-modules/generic/default.nix
+++ b/pkgs/development/python-modules/generic/default.nix
@@ -44,6 +44,9 @@
 # Execute after shell hook
 , postShellHook ? ""
 
+# Don't pass --old-and-unmanageable to install
+, noOldAndUnmanageable ? false
+
 , ... } @ attrs:
 
 # Keep extra attributes from `attrs`, e.g., `patchPhase', etc.
@@ -104,7 +107,7 @@ python.stdenv.mkDerivation (attrs // {
 
     ${python}/bin/${python.executable} setup.py install \
       --install-lib=$out/lib/${python.libPrefix}/site-packages \
-      --old-and-unmanageable \
+      ${if noOldAndUnmanageable then "" else "--old-and-unmanageable"} \
       --prefix="$out" ${lib.concatStringsSep " " setupPyInstallFlags}
 
     # --install-lib:
