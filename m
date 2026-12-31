From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] undercut-f1: use versionCheckHook instead of a custom install check
Date: Thu, 31 Dec 2026 11:24:37 +0000
Message-ID: <609787.patch.fcc35e3c60b3@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/fcc35e3c60b3a26fc0f385aef2d67fd03dd3c13b
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112437.i8Cm1aDpVeOTct2xv8gKTbgQUeEINa_rZFrgFG0dctY@z>

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I73570e75fc3ab81252a7386c753c3c226a6a6964
---
 pkgs/by-name/un/undercut-f1/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/un/undercut-f1/package.nix b/pkgs/by-name/un/undercut-f1/package.nix
index e45dd4d67349..8d7b1bb61782 100644
--- a/pkgs/by-name/un/undercut-f1/package.nix
+++ b/pkgs/by-name/un/undercut-f1/package.nix
@@ -86,10 +86,6 @@ buildDotnetModule rec {
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
-  installCheckPhase = ''
-    $out/bin/undercutf1 --version | grep -q "${version}"
-  '';
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
