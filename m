From: "Tomasz Kontusz" <tomasz.kontusz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mini-httpd: add -ansi to CFLAGS
Date: Sat, 02 Apr 2016 22:53:57 +0000
Message-ID: <14410.patch.36135033b648@nixpkgs.nixlore.dev>
In-Reply-To: <14410@nixpkgs.nixlore.dev>
References: <14410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14410/commits/36135033b6485b05cc5370a0ff0845c518a60542
X-GitHub-Login: ktosiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/mini-httpd/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/http/mini-httpd/default.nix b/pkgs/servers/http/mini-httpd/default.nix
index 4cba9bc06687..5425ffb919f4 100644
--- a/pkgs/servers/http/mini-httpd/default.nix
+++ b/pkgs/servers/http/mini-httpd/default.nix
@@ -8,6 +8,8 @@ stdenv.mkDerivation rec {
     sha256 = "1x4b6x40ymbaamqqq9p97lc0mnah4q7bza04fjs35c8agpm19zir";
   };
 
+  configureFlagsArray = [ "CFLAGS=-ansi" ];
+
   buildInputs = [ boost ];
 
   enableParallelBuilding = true;
