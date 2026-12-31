From: "Eric Wolf" <robo-eric@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/74] mbuild: fix version mismatch
Date: Thu, 31 Dec 2026 04:00:33 +0000
Message-ID: <609704.patch.2f553c9af667@nixpkgs.nixlore.dev>
In-Reply-To: <609704@nixpkgs.nixlore.dev>
References: <609704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609704/commits/2f553c9af6675f276b442afdf390edf67dcc36dd
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mb/mbuild/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/mb/mbuild/package.nix b/pkgs/by-name/mb/mbuild/package.nix
index 3eede829950e..486b0e7ef816 100644
--- a/pkgs/by-name/mb/mbuild/package.nix
+++ b/pkgs/by-name/mb/mbuild/package.nix
@@ -19,6 +19,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   build-system = with python3Packages; [ setuptools ];
 
+  postPatch = ''
+    # https://github.com/intelxed/mbuild/issues/66
+    substituteInPlace setup.py \
+      --replace-fail "version='0.2496'" "version='${finalAttrs.version}'"
+  '';
+
   passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
   meta = {
