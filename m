From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] getmail6: 6.21.04 -> 6.22.00
Date: Sat, 02 Jan 2027 05:25:22 +0000
Message-ID: <610441.patch.42ed3ffa0773@nixpkgs.nixlore.dev>
In-Reply-To: <610441@nixpkgs.nixlore.dev>
References: <610441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610441/commits/42ed3ffa077312d57ce63e71f3e7708c3b1045a8
X-GitHub-Login: R1n4eu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/getmail6/getmail6/compare/v6.21.04...v6.22.00

Changelog: https://github.com/getmail6/getmail6/blob/v6.22.00/docs/CHANGELOG

Co-authored-by: faukah <fau@faukah.com>
---
 pkgs/by-name/ge/getmail6/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ge/getmail6/package.nix b/pkgs/by-name/ge/getmail6/package.nix
index 52b152f732f8..97faa7d5865d 100644
--- a/pkgs/by-name/ge/getmail6/package.nix
+++ b/pkgs/by-name/ge/getmail6/package.nix
@@ -8,14 +8,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "getmail6";
-  version = "6.21.04";
+  version = "6.22.00";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "getmail6";
     repo = "getmail6";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UQEbY/lWrf5miHyW3enkBqk39TePzZIClg+NY8ulzAs=";
+    hash = "sha256-G2wRyjFEpFhT1OxE76ln5LObnDDNv/Dh35aRYbd+yCQ=";
   };
 
   build-system = with python3.pkgs; [
@@ -35,7 +35,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     sed -e 's,/usr/bin/getmail,$(dirname $0)/getmail,' -i getmails
 
     substituteInPlace test/test_mock_servers.py \
-      --replace-fail '/bin/true' '${lib.getExe' coreutils "true"}'
+      --replace-fail ' /usr/bin/true' ' ${lib.getExe' coreutils "true"}'
+    substituteInPlace test/test_{mark_read,mock_servers,scram}.py \
+      --replace-fail ' /bin/true' ' ${lib.getExe' coreutils "true"}'
   '';
 
   nativeCheckInputs = with python3.pkgs; [
@@ -46,7 +48,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     # incompatible with sandbox
     "test_full_imap"
     "test_idle_expunge_abort_imap"
-    "test_imap_ssl_parameters"
   ];
 
   meta = {
