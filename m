From: "Daiderd Jordan" <daiderd.jordan@hgst.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages: dulwich disable tests on darwin
Date: Mon, 18 Jul 2016 17:16:10 +0000
Message-ID: <17071.patch.cb40b4aafdd6@nixpkgs.nixlore.dev>
In-Reply-To: <17071@nixpkgs.nixlore.dev>
References: <17071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17071/commits/cb40b4aafdd6593b9cddbd1b11c3d89ac2a7096f
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b8eefafa4ad8..7bdf54917462 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9359,6 +9359,8 @@ in modules // {
     # Only test dependencies
     buildInputs = with self; [ pkgs.git gevent geventhttpclient pkgs.glibcLocales mock fastimport ];
 
+    doCheck = !stdenv.isDarwin;
+
     meta = {
       description = "Simple Python implementation of the Git file formats and protocols";
       homepage = http://samba.org/~jelmer/dulwich/;
