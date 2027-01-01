From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] getmail6: fix getmails not finding getmail
Date: Fri, 01 Jan 2027 17:27:35 +0000
Message-ID: <610230.patch.1e878658b74e@nixpkgs.nixlore.dev>
In-Reply-To: <610230@nixpkgs.nixlore.dev>
References: <610230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610230/commits/1e878658b74ee883ddaa3f281e6637e74c75cff9
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I65b2ed27ac60b1e79dbabcc9d24c934e6a6a6964
---
 pkgs/by-name/ge/getmail6/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ge/getmail6/package.nix b/pkgs/by-name/ge/getmail6/package.nix
index 97faa7d5865d..3171b4e8a421 100644
--- a/pkgs/by-name/ge/getmail6/package.nix
+++ b/pkgs/by-name/ge/getmail6/package.nix
@@ -32,7 +32,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     # getmail spends a lot of effort to build an absolute path for
     # documentation installation; too bad it is counterproductive now
     sed -e '/datadir or prefix,/d' -i setup.py
-    sed -e 's,/usr/bin/getmail,$(dirname $0)/getmail,' -i getmails
+    substituteInPlace getmails \
+      --replace-fail 'rcfiles="getmail"' "rcfiles=\"$out/bin/getmail\""
 
     substituteInPlace test/test_mock_servers.py \
       --replace-fail ' /usr/bin/true' ' ${lib.getExe' coreutils "true"}'
