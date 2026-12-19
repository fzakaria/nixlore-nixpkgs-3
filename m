From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] coolercontrold: run liqctld tests
Date: Sat, 19 Dec 2026 17:14:22 +0000
Message-ID: <604733.patch.e237f590c1fe@nixpkgs.nixlore.dev>
In-Reply-To: <604733@nixpkgs.nixlore.dev>
References: <604733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604733/commits/e237f590c1fea2fd7d719be4d785fed8b410fc49
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/co/coolercontrold/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/co/coolercontrold/package.nix b/pkgs/by-name/co/coolercontrold/package.nix
index b51257a1f254..5e7936d39684 100644
--- a/pkgs/by-name/co/coolercontrold/package.nix
+++ b/pkgs/by-name/co/coolercontrold/package.nix
@@ -48,6 +48,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-YtoqMGPJ3dwvt5FxVdMn//xHgVmkZwSTqXZW08GgOwQ=";
 
+  nativeCheckInputs = [
+    liquidctl
+    python3Packages.python
+  ];
+
+  postCheck = ''
+    XDG_RUNTIME_DIR=$TMPDIR make test-liqctld LIQCTLD_TESTS_REQUIRED=1
+  '';
+
   postInstall = ''
     install -Dm444 systemd/coolercontrold.service -t $out/lib/systemd/system
     substituteInPlace $out/lib/systemd/system/coolercontrold.service \
