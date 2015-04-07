From: "Spencer Whitt" <sw@swhitt.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fail2ban: include systemd on Linux only
Date: Tue, 07 Apr 2015 16:47:49 +0000
Message-ID: <7244.patch.3885fc5c3bf3@nixpkgs.nixlore.dev>
In-Reply-To: <7244@nixpkgs.nixlore.dev>
References: <7244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7244/commits/3885fc5c3bf34f0fd481ec5f9dd608a9d94eff14
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/fail2ban/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/fail2ban/default.nix b/pkgs/tools/security/fail2ban/default.nix
index b77f16947723..03e193dacc71 100644
--- a/pkgs/tools/security/fail2ban/default.nix
+++ b/pkgs/tools/security/fail2ban/default.nix
@@ -14,7 +14,8 @@ pythonPackages.buildPythonPackage {
 
   buildInputs = [ unzip ];
 
-  pythonPath = [ systemd python.modules.sqlite3 gamin ];
+  pythonPath = (stdenv.lib.optional stdenv.isLinux systemd)
+    ++ [ python.modules.sqlite3 gamin ];
 
   preConfigure = ''
     substituteInPlace setup.cfg \
