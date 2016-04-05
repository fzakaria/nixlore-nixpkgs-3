From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/60] nixos/taskserver/doc: Improve example org name
Date: Tue, 05 Apr 2016 17:20:59 +0000
Message-ID: <14476.patch.940120a71193@nixpkgs.nixlore.dev>
In-Reply-To: <14476@nixpkgs.nixlore.dev>
References: <14476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14476/commits/940120a711930eab13883f56c677cf2a4580b14e
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suggested by @nbp:

"Choose a better organization name in this example, such that it is less
confusing. Maybe something like my-company"

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/modules/services/misc/taskserver/doc.xml | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/misc/taskserver/doc.xml b/nixos/modules/services/misc/taskserver/doc.xml
index 15125b1411bd..48591129264a 100644
--- a/nixos/modules/services/misc/taskserver/doc.xml
+++ b/nixos/modules/services/misc/taskserver/doc.xml
@@ -102,11 +102,11 @@
   services.taskserver.enable = true;
   services.taskserver.fqdn = "server";
   services.taskserver.listenHost = "::";
-  services.taskserver.organisations.NixOS.users = [ "alice" ];
+  services.taskserver.organisations.my-company.users = [ "alice" ];
 }
 </screen>
-      This creates an organisation called <literal>NixOS</literal> with the user
-      <literal>alice</literal>.
+      This creates an organisation called <literal>my-company</literal> with the
+      user <literal>alice</literal>.
     </para>
 
     <para>
@@ -114,7 +114,7 @@
       machine <literal>alicebox</literal>, all we need to do is something like
       this:
 <screen>
-$ ssh server nixos-taskserver user export NixOS alice | sh
+$ ssh server nixos-taskserver user export my-company alice | sh
 </screen>
       Of course, if no SSH daemon is available on the server you can also copy
       &amp; paste it directly into a shell.
