From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] github-copilot-cli: reenable version check
Date: Wed, 16 Dec 2026 12:00:17 +0000
Message-ID: <603166.patch.c8be8f259635@nixpkgs.nixlore.dev>
In-Reply-To: <603166@nixpkgs.nixlore.dev>
References: <603166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603166/commits/c8be8f259635b51e4cc8f224d06117bc1f3b248f
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The install check phase was removed in edfe37f3b400 (github-copilot-cli:
1.0.61 -> 1.0.73, 2026-07-23) / #534884, but that seems to have been
accidental, or at least wasn't explained in the commit message or pull
request discussion.  That change meant we stopped using and benefiting
from the version check hook.  Restore the install check phase so we
resume doing that basic check of the executables before calling the
build good.
---
 pkgs/by-name/gi/github-copilot-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gi/github-copilot-cli/package.nix b/pkgs/by-name/gi/github-copilot-cli/package.nix
index 270ec737b4a3..bb2448315c0d 100644
--- a/pkgs/by-name/gi/github-copilot-cli/package.nix
+++ b/pkgs/by-name/gi/github-copilot-cli/package.nix
@@ -86,6 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
       --prefix PATH : "${lib.makeBinPath [ bash ]}"
   '';
 
+  doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   passthru.updateScript = ./update.sh;
