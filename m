From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/3proxy: manual validation fix
Date: Thu, 19 Dec 2019 22:20:47 +0000
Message-ID: <76069.patch.b6f87c688b22@nixpkgs.nixlore.dev>
In-Reply-To: <76069@nixpkgs.nixlore.dev>
References: <76069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76069/commits/b6f87c688b224c1d79bd7e8b8d2bdbeda3e20c76
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/3proxy.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/networking/3proxy.nix b/nixos/modules/services/networking/3proxy.nix
index d922e2f41c6a..26aa16679467 100644
--- a/nixos/modules/services/networking/3proxy.nix
+++ b/nixos/modules/services/networking/3proxy.nix
@@ -23,17 +23,17 @@ in {
 
         Example users file with plain-text passwords:
 
-        <para>
+        <literal>
           test1:CL:password1
           test2:CL:password2
-        </para>
+        </literal>
 
         Example users file with md5-crypted passwords:
 
-        <para>
+        <literal>
           test1:CR:$1$tFkisVd2$1GA8JXkRmTXdLDytM/i3a1
           test2:CR:$1$rkpibm5J$Aq1.9VtYAn0JrqZ8M.1ME.
-        </para>
+        </literal>
 
         You can generate md5-crypted passwords via https://unix4lyfe.org/crypt/
         Note that htpasswd tool generates incompatible md5-crypted passwords.
@@ -129,7 +129,8 @@ in {
               </itemizedlist>
 
               Double authentication is possible, e.g.
-              <para>
+
+              <literal>
                 {
                   auth = [ "iponly" "strong" ];
                   acl = [
@@ -143,7 +144,7 @@ in {
                     }
                   ];
                 }
-              </para>
+              </literal>
               In this example strong username authentication is not required to access 192.168.0.0/16.
             '';
           };
