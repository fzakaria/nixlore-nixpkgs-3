From: "Mark Polyakov" <mark@markasoftware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinfoil-cli: 0.14.7 -> 0.19.40
Date: Thu, 17 Dec 2026 07:13:24 +0000
Message-ID: <603532.patch.4d3679fde679@nixpkgs.nixlore.dev>
In-Reply-To: <603532@nixpkgs.nixlore.dev>
References: <603532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603532/commits/4d3679fde6791f89664abab94059559f5bb636f3
X-GitHub-Login: markasoftware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinfoil-cli/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ti/tinfoil-cli/package.nix b/pkgs/by-name/ti/tinfoil-cli/package.nix
index 87cd3b02c8a1..45a4499b9da7 100644
--- a/pkgs/by-name/ti/tinfoil-cli/package.nix
+++ b/pkgs/by-name/ti/tinfoil-cli/package.nix
@@ -7,19 +7,21 @@
 
 buildGoModule (finalAttrs: {
   pname = "tinfoil-cli";
-  version = "0.14.7";
+  version = "0.19.40";
 
   src = fetchFromGitHub {
     owner = "tinfoilsh";
     repo = "tinfoil-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-csFYToNR1CyVNtrXxdFJ90qAotWa/EDcRE2rvC/MG18=";
+    hash = "sha256-duXaQmMV803MSRPjx+gwc0AuSR1DlPKMN/Q8NY7xeXg=";
   };
 
-  vendorHash = "sha256-VyZfBhmbH8PiY4RE7e6XFrYztSRzFo3BzFFcf4QcU34=";
+  vendorHash = "sha256-Hvt4XjR0DJwptvQRd5QCCbNl06VlsB8bYEQFUBnr3EU=";
 
-  # The attestation test requires internet access
-  checkFlags = [ "-skip=TestAttestationVerifySEV" ];
+  # AttestationVerifySEV requires net. SelfUpdateRejectsUnsafeTargets matching regex requires setuid/setgid
+  checkFlags = [
+    "-skip=TestAttestationVerifySEV|TestSelfUpdateRejectsUnsafeTargets/[gu]rwxr-xr-x"
+  ];
 
   postInstall = ''
     mv $out/bin/tinfoil-cli $out/bin/tinfoil
