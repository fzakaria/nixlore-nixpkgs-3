From: "Florian" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glances: fix build
Date: Thu, 24 Dec 2026 10:32:25 +0000
Message-ID: <606844.patch.ee4d6aea08b9@nixpkgs.nixlore.dev>
In-Reply-To: <606844@nixpkgs.nixlore.dev>
References: <606844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606844/commits/ee4d6aea08b96ccbfd347d0eee04bd1ca87fa146
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes: "The 'glances' derivation has version '5.0.0.1'
but .dist-info/METADATA specifies version '5.0.0'"

Signed-off-by: Florian <florian.brandes@posteo.de>
---
 pkgs/by-name/gl/glances/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/gl/glances/package.nix b/pkgs/by-name/gl/glances/package.nix
index 9fc9da9888eb..adf22b623f11 100644
--- a/pkgs/by-name/gl/glances/package.nix
+++ b/pkgs/by-name/gl/glances/package.nix
@@ -25,6 +25,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   build-system = with python3Packages; [ setuptools ];
 
+  nativeBuildInputs = [
+    python3Packages.pyprojectVersionPatchHook
+  ];
+
   # On Darwin this package segfaults due to mismatch of pure and impure
   # CoreFoundation. This issues was solved for binaries but for interpreted
   # scripts a workaround below is still required.
