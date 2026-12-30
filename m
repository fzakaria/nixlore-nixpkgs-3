From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vim: 9.2.1252 -> 9.2.1628
Date: Wed, 30 Dec 2026 04:21:15 +0000
Message-ID: <609270.patch.6c2093f57dd9@nixpkgs.nixlore.dev>
In-Reply-To: <609270@nixpkgs.nixlore.dev>
References: <609270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609270/commits/6c2093f57dd9532b32ce67c07cd8105a002deda7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/vim/vim/compare/v9.2.1252...v9.2.1628

Security fixes:

- 9.2.1308: GHSA-p99j-mfjp-r4cg (medium)
  Insecure Socket Directory
- 9.2.1309: GHSA-26qr-jvfj-hcwm (low)
  Heap Buffer Overflow with Crafted Spell File
- 9.2.1342: GHSA-pp46-p33v-78rf (low)
  Command Execution via CSS Omni-Completion
- 9.2.1346: GHSA-cgcr-vx5v-wf6q (low)
  Command Execution via PowerShell Keyword Lookup
- 9.2.1352: CVE-2026-134832 (low)
  'tagsecure' Bypass via Escaped URL in Tags File
- 9.2.1421: GHSA-6mf5-6cf6-hf9c (medium)
  Windows: job_start() and system() run executables from cwd
- 9.2.1540: CVE-2026-154491 (medium)
  Arbitrary Ex Command Execution via File Names in C Omni-Completion
- 9.2.1541: CVE-2026-155334 (medium)
  Out-of-bounds Read in Terminal OSC String Handling
- 9.2.1542: CVE-2026-155335 (medium)
  Out-of-bounds Read via Shared Node Reference in Spell File
- 9.2.1543: CVE-2026-155336 (medium)
  Out-of-bounds Read and Untrusted Pointer Dereference via Spell File Prefix Tree
- 9.2.1544: CVE-2026-155337 (medium)
  Arbitrary Code Execution via Netrw Menu Construction
- 9.2.1545: CVE-2026-155333 (medium)
  Arbitrary Command Execution via Directory Name in Hare Filetype Detection
- 9.2.1606: CVE-2026-160590 (medium)
  Arbitrary Command Execution via Directory Name in Ruby Filetype Plugin
- 9.2.1607: CVE-2026-160589 (medium)
  Arbitrary Command Execution via Directory Name in Cucumber Filetype Plugin
- 9.2.1608: CVE-2026-160591 (high)
  Arbitrary Command Execution via Key Codes Set from a Modeline
- 9.2.1609: CVE-2026-160592 (medium)
  Arbitrary command execution when opening a file below a directory with backticks
- 9.2.1610: CVE-2026-160593 (medium)
  Code injection via crafted file names in netrw
- 9.2.1611: CVE-2026-160641 (medium)
  Code execution via gf on a crafted Vim import line

(cherry picked from commit b479b56795f47a6e3ebe6ff1b6567dee4982eec4)
---
 pkgs/applications/editors/vim/common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/common.nix b/pkgs/applications/editors/vim/common.nix
index fcf1ebcab064..778b9453947b 100644
--- a/pkgs/applications/editors/vim/common.nix
+++ b/pkgs/applications/editors/vim/common.nix
@@ -4,7 +4,7 @@
   stdenv,
 }:
 rec {
-  version = "9.2.1252";
+  version = "9.2.1628";
 
   outputs = [
     "out"
@@ -15,7 +15,7 @@ rec {
     owner = "vim";
     repo = "vim";
     rev = "v${version}";
-    hash = "sha256-k5Na69KYXb7kxajpJFv9+vBymApaio7TwHrETudAGrk=";
+    hash = "sha256-eSN9euTRci1G6pzcngrZt2+oKQHmVFbqng0nufgk2Hs=";
   };
 
   enableParallelBuilding = true;
