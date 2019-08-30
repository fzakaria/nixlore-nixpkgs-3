From: "SRGOM" <SRGOM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] manual.configuration.userManagement: mkpasswd
Date: Fri, 30 Aug 2019 02:32:49 +0000
Message-ID: <67742.patch.23629a1499fe@nixpkgs.nixlore.dev>
In-Reply-To: <67742@nixpkgs.nixlore.dev>
References: <67742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67742/commits/23629a1499fee34c179c697e61c2ba8964d71522
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addressed @teto's comments
---
 nixos/doc/manual/configuration/user-mgmt.xml | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/nixos/doc/manual/configuration/user-mgmt.xml b/nixos/doc/manual/configuration/user-mgmt.xml
index b6ef459c40aa..00b955900a8d 100644
--- a/nixos/doc/manual/configuration/user-mgmt.xml
+++ b/nixos/doc/manual/configuration/user-mgmt.xml
@@ -37,12 +37,7 @@
   groups, such as useradd, are no longer available. Passwords may still be
   assigned by setting the user's
   <link linkend="opt-users.users._name__.hashedPassword">hashedPassword</link>
-  option. A hashed password can be generated using <command>mkpasswd -m
-  sha-512</command> after installing the <literal>mkpasswd</literal> package. 
-  (Careful, the default installed <literal> expect </literal> package also 
-   provides a utility with the same name. Use 
-   <literal> nix-env -qA nixos.expect </literal> to install the mkpasswd utility
-   for generating password hash.)
+  option. A hashed password can be generated using <command>nix-shell --pure -p mkpasswd --run "mkpasswd -m sha-512"</command>
  </para>
  <para>
   A user ID (uid) is assigned automatically. You can also specify a uid
