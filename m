From: "SRGOM" <SRGOM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] manual.configuration.userManagement: mkpasswd
Date: Fri, 30 Aug 2019 02:32:48 +0000
Message-ID: <67742.patch.16a0408ce775@nixpkgs.nixlore.dev>
In-Reply-To: <67742@nixpkgs.nixlore.dev>
References: <67742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67742/commits/16a0408ce775fa3dba4f24954e61f6333b29a050
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added clarification about mkpasswd in User Management section of the manual
---
 nixos/doc/manual/configuration/user-mgmt.xml | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/configuration/user-mgmt.xml b/nixos/doc/manual/configuration/user-mgmt.xml
index 4b1710f3a2b1..b6ef459c40aa 100644
--- a/nixos/doc/manual/configuration/user-mgmt.xml
+++ b/nixos/doc/manual/configuration/user-mgmt.xml
@@ -38,7 +38,11 @@
   assigned by setting the user's
   <link linkend="opt-users.users._name__.hashedPassword">hashedPassword</link>
   option. A hashed password can be generated using <command>mkpasswd -m
-  sha-512</command> after installing the <literal>mkpasswd</literal> package.
+  sha-512</command> after installing the <literal>mkpasswd</literal> package. 
+  (Careful, the default installed <literal> expect </literal> package also 
+   provides a utility with the same name. Use 
+   <literal> nix-env -qA nixos.expect </literal> to install the mkpasswd utility
+   for generating password hash.)
  </para>
  <para>
   A user ID (uid) is assigned automatically. You can also specify a uid
