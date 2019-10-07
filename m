From: "Florian Peter" <florian.peter@gmx.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] scylladb: patch shebangs in further input file
Date: Mon, 07 Oct 2019 05:32:47 +0000
Message-ID: <70576.patch.7a4f48035b92@nixpkgs.nixlore.dev>
In-Reply-To: <70576@nixpkgs.nixlore.dev>
References: <70576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70576/commits/7a4f48035b92d7adb2822e476b8b0396bf629c2e
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/scylladb/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/scylladb/default.nix b/pkgs/servers/scylladb/default.nix
index b3e3e9759151..cadc07944bb9 100644
--- a/pkgs/servers/scylladb/default.nix
+++ b/pkgs/servers/scylladb/default.nix
@@ -77,6 +77,7 @@ gcc8Stdenv.mkDerivation {
 
   postPatch = ''
     patchShebangs ./configure.py
+    patchShebangs seastar/json/json2code.py
   '';
 
   configurePhase = ''
