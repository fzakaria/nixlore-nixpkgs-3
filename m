From: "Oleg Pykhalov" <go.wigust@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mycli: Add paramiko as a propagated build input
Date: Sun, 12 Jan 2020 09:19:49 +0000
Message-ID: <77546.patch.2c7c3865b6a5@nixpkgs.nixlore.dev>
In-Reply-To: <77546@nixpkgs.nixlore.dev>
References: <77546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77546/commits/2c7c3865b6a543c35c9ae12f9e5c6aa5ac852ab9
X-GitHub-Login: wigust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes error:

    Cannot use SSH transport because paramiko isn't installed, please
    install paramiko or don't use --ssh-host=
---
 pkgs/tools/admin/mycli/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/mycli/default.nix b/pkgs/tools/admin/mycli/default.nix
index 1783c1ae04d9..7414b83b16e7 100644
--- a/pkgs/tools/admin/mycli/default.nix
+++ b/pkgs/tools/admin/mycli/default.nix
@@ -15,7 +15,7 @@ buildPythonApplication rec {
   };
 
   propagatedBuildInputs = [
-    pymysql configobj sqlparse prompt_toolkit pygments click pycrypto cli-helpers
+    paramiko pymysql configobj sqlparse prompt_toolkit pygments click pycrypto cli-helpers
   ];
 
   checkInputs = [ pytest mock glibcLocales ];
