From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qui: drop redundant versionCheckProgramArg
Date: Tue, 22 Dec 2026 19:01:29 +0000
Message-ID: <606065.patch.a43cc54a83ed@nixpkgs.nixlore.dev>
In-Reply-To: <606065@nixpkgs.nixlore.dev>
References: <606065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606065/commits/a43cc54a83ed06257a519932240add38cf4e90e1
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/qui/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
index b0e312e21539..809352e62eff 100644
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
