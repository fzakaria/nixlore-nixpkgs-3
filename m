From: "Ben Creasy" <ben@bencreasy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Tip on unattended install
Date: Tue, 20 Feb 2018 02:34:14 +0000
Message-ID: <35210.patch.266c36203063@nixpkgs.nixlore.dev>
In-Reply-To: <35210@nixpkgs.nixlore.dev>
References: <35210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35210/commits/266c3620306362c7c0addff2cdb9a96b591687b9
X-GitHub-Login: jcrben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Potentially closes https://github.com/NixOS/nixpkgs/issues/14312
---
 nixos/doc/manual/installation/installing.xml | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
index d4746f2eb3a8..659b8aa355f0 100644
--- a/nixos/doc/manual/installation/installing.xml
+++ b/nixos/doc/manual/installation/installing.xml
@@ -279,7 +279,15 @@ Retype new UNIX password: ***
 
   </listitem>
 
-  <listitem><para>If everything went well:
+  <listitem>
+    <note>
+      <para>
+        To prevent the password prompt, set <code>users.mutableUsers = false;</code> in
+        <filename>configuration.nix</filename>, which allows unattended installation
+        necessary in automation.
+      </para>
+    </note>
+    <para>If everything went well:
 
 <screen>
 # reboot</screen>
