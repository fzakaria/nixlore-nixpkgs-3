From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] mdserve: enable version check
Date: Thu, 31 Dec 2026 11:24:37 +0000
Message-ID: <609787.patch.19bef312812f@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/19bef312812f550ba69cef0cda5a3786ffb38c46
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112437.4ukWgFo2e9Fu9Y_OMhaIWAN3mhwIUh2tn4RXPbl1eYY@z>

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I5c7affdc221b5e7ceb3acdc656d2a4e46a6a6964
---
 pkgs/by-name/md/mdserve/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/md/mdserve/package.nix b/pkgs/by-name/md/mdserve/package.nix
index 256111ad1962..13d2a20fc783 100644
--- a/pkgs/by-name/md/mdserve/package.nix
+++ b/pkgs/by-name/md/mdserve/package.nix
@@ -22,6 +22,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   __darwinAllowLocalNetworking = true;
 
+  doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   checkFlags = [
