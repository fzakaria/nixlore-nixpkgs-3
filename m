From: "Brice Waegeneire" <brice.wge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pam_ssh_agent_auth: add license and fix manual
Date: Fri, 31 May 2019 16:18:03 +0000
Message-ID: <62317.patch.0cf67423e237@nixpkgs.nixlore.dev>
In-Reply-To: <62317@nixpkgs.nixlore.dev>
References: <62317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62317/commits/0cf67423e237c2ff64ac9f72b01bc8c0d44206d2
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Help with #43716
---
 pkgs/os-specific/linux/pam_ssh_agent_auth/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/pam_ssh_agent_auth/default.nix b/pkgs/os-specific/linux/pam_ssh_agent_auth/default.nix
index 48c02be9c389..a7e43290666f 100644
--- a/pkgs/os-specific/linux/pam_ssh_agent_auth/default.nix
+++ b/pkgs/os-specific/linux/pam_ssh_agent_auth/default.nix
@@ -16,12 +16,15 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ pam openssl perl ];
 
+  configureFlags = [ "--with-mantype=man" ];
+
   enableParallelBuilding = true;
 
-  meta = {
+  meta = with stdenv.lib; {
     homepage = http://pamsshagentauth.sourceforge.net/;
     description = "PAM module for authentication through the SSH agent";
-    maintainers = [ stdenv.lib.maintainers.eelco ];
-    platforms = stdenv.lib.platforms.linux;
+    maintainers = with maintainers; [ eelco ];
+    license = licenses.openssl;
+    platforms = platforms.linux;
   };
 }
