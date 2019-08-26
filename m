From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/3proxy: note about htpasswd
Date: Mon, 26 Aug 2019 14:48:07 +0000
Message-ID: <67507.patch.823d6698bb18@nixpkgs.nixlore.dev>
In-Reply-To: <67507@nixpkgs.nixlore.dev>
References: <67507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67507/commits/823d6698bb1802e673bd0f02a97d8ac0606c1b4f
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/3proxy.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/3proxy.nix b/nixos/modules/services/networking/3proxy.nix
index b5f5e7076096..d922e2f41c6a 100644
--- a/nixos/modules/services/networking/3proxy.nix
+++ b/nixos/modules/services/networking/3proxy.nix
@@ -31,11 +31,12 @@ in {
         Example users file with md5-crypted passwords:
 
         <para>
-          "test1:CR:$1$tFkisVd2$1GA8JXkRmTXdLDytM/i3a1"
-          "test2:CR:$1$rkpibm5J$Aq1.9VtYAn0JrqZ8M.1ME."
+          test1:CR:$1$tFkisVd2$1GA8JXkRmTXdLDytM/i3a1
+          test2:CR:$1$rkpibm5J$Aq1.9VtYAn0JrqZ8M.1ME.
         </para>
 
         You can generate md5-crypted passwords via https://unix4lyfe.org/crypt/
+        Note that htpasswd tool generates incompatible md5-crypted passwords.
         Consult <link xlink:href="https://github.com/z3APA3A/3proxy/wiki/How-To-(incomplete)#USERS">documentation</link> for more information.
       '';
     };
