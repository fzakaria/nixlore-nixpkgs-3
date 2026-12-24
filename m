From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] qui: drop redundant versionCheckProgramArg
Date: Thu, 24 Dec 2026 09:41:38 +0000
Message-ID: <606832.patch.d0a2aaaa6c97@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/d0a2aaaa6c970f19f940c591c88db8f4008e31ce
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094138.kYOWpF8SzMFMJ4vYjy0wd9uZFvwRWXg0sjIRCZ5aUKE@z>

(cherry picked from commit a43cc54a83ed06257a519932240add38cf4e90e1)
---
 pkgs/by-name/qu/qui/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
index 5c8e8124065f..d8fa3c37e78c 100644
--- a/pkgs/by-name/qu/qui/package.nix
+++ b/pkgs/by-name/qu/qui/package.nix
@@ -60,10 +60,7 @@ buildGoModule (finalAttrs: {
     in
     [ "-skip=^${lib.join "$|^" skippedTests}$" ];
 
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-  versionCheckProgramArg = "version";
+  nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
   # Required for tests on Darwin
