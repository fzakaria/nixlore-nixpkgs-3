From: =?utf-8?q?Kry=C5=A1tof_Baksa?= <git@baksa.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fdroidserver: Fix building with build server VM
Date: Mon, 21 Dec 2026 21:01:28 +0000
Message-ID: <605711.patch.45b5ea1c426b@nixpkgs.nixlore.dev>
In-Reply-To: <605711@nixpkgs.nixlore.dev>
References: <605711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605711/commits/45b5ea1c426bbbb1b36409b54ff31953e80319ca
X-GitHub-Login: Golbinex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221210128.35KPn49-uy4PYqC2M1ZOmakvp0aXr0brp4WY9t38I0U@z>

---
 pkgs/by-name/fd/fdroidserver/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/fd/fdroidserver/package.nix b/pkgs/by-name/fd/fdroidserver/package.nix
index f2186b511a3a..6337681b4d6b 100644
--- a/pkgs/by-name/fd/fdroidserver/package.nix
+++ b/pkgs/by-name/fd/fdroidserver/package.nix
@@ -46,6 +46,9 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   postPatch = ''
     substituteInPlace fdroidserver/common.py \
       --replace-fail "FDROID_PATH = os.path.realpath(os.path.join(os.path.dirname(__file__), '..'))" "FDROID_PATH = '$out/bin'"
+    substituteInPlace fdroidserver/build.py \
+        --replace-fail "'git', 'rev-parse', 'HEAD'" \
+                      "'echo', '${finalAttrs.src.rev or finalAttrs.version}'"
   '';
 
   preConfigure = ''
@@ -57,6 +60,10 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       --bash completion/bash-completion
   '';
 
+  postFixup = ''
+    cp $src/fdroid $out/${pythonPackages.python.sitePackages}/
+  '';
+
   nativeBuildInputs = [ installShellFiles ];
 
   build-system = with pythonPackages; [
