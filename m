From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] coolercontrold: run liqctld tests
Date: Sat, 21 Nov 2026 12:32:44 +0000
Message-ID: <591265.patch.e237f590c1fe@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/e237f590c1fea2fd7d719be4d785fed8b410fc49
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121123244.-iOWB2bHI4X0tJIcKGusze5qaMITZz4GWiNVM4bp0g0@z>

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
