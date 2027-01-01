From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] getmail6: 6.21.04 -> 6.22.00
Date: Fri, 01 Jan 2027 17:27:35 +0000
Message-ID: <610230.patch.db94b643df5c@nixpkgs.nixlore.dev>
In-Reply-To: <610230@nixpkgs.nixlore.dev>
References: <610230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610230/commits/db94b643df5cf5cef1103a52c84308ac66dbc625
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Ib897383582d0330e99ce08db7cdf97cb6a6a6964
---
 pkgs/by-name/ge/getmail6/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ge/getmail6/package.nix b/pkgs/by-name/ge/getmail6/package.nix
index 52b152f732f8..a884fb746ec6 100644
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
@@ -34,8 +34,10 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     sed -e '/datadir or prefix,/d' -i setup.py
     sed -e 's,/usr/bin/getmail,$(dirname $0)/getmail,' -i getmails
 
+    substituteInPlace test/test_{mark_read,mock_servers,scram}.py \
+      --replace-fail ' /bin/true' ' ${lib.getExe' coreutils "true"}'
     substituteInPlace test/test_mock_servers.py \
-      --replace-fail '/bin/true' '${lib.getExe' coreutils "true"}'
+      --replace-fail ' /usr/bin/true' ' ${lib.getExe' coreutils "true"}'
   '';
 
   nativeCheckInputs = with python3.pkgs; [
