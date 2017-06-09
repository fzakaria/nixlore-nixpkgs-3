From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] metasploit: add missing update deps to shell.nix
Date: Fri, 09 Jun 2017 21:12:04 +0000
Message-ID: <26495.patch.0cab4cac1271@nixpkgs.nixlore.dev>
In-Reply-To: <26495@nixpkgs.nixlore.dev>
References: <26495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26495/commits/0cab4cac1271e74dae32cf8ae34e98ee2d9b80c2
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/metasploit/shell.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/security/metasploit/shell.nix b/pkgs/tools/security/metasploit/shell.nix
index 7d1b66ba419f..cd7a01214c6a 100644
--- a/pkgs/tools/security/metasploit/shell.nix
+++ b/pkgs/tools/security/metasploit/shell.nix
@@ -3,6 +3,8 @@ with import <nixpkgs> {};
 stdenv.mkDerivation {
   name = "env";
   buildInputs = [
+    ruby.devEnv
+    git
     sqlite
     libpcap
     postgresql
