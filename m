From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "Manual: rephrase definition for indented strings"
Date: Sat, 30 Apr 2016 13:28:51 +0000
Message-ID: <15103.patch.a78efe58e3ab@nixpkgs.nixlore.dev>
In-Reply-To: <15103@nixpkgs.nixlore.dev>
References: <15103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15103/commits/a78efe58e3ab0a31c9d15de051f4bf6bc6d14efb
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/configuration/config-file.xml | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/nixos/doc/manual/configuration/config-file.xml b/nixos/doc/manual/configuration/config-file.xml
index 645257687fd6..9b240979273d 100644
--- a/nixos/doc/manual/configuration/config-file.xml
+++ b/nixos/doc/manual/configuration/config-file.xml
@@ -106,15 +106,11 @@ networking.extraHosts =
   '';
 </programlisting>
 
-      The main difference is that it strips from each line
-      a number of spaces equal to the minimal indentation of
-      the string as a whole (disregarding the indentation of
-      empty lines), and that characters like
+      The main difference is that preceding whitespace is
+      automatically stripped from each line, and that characters like
       <literal>"</literal> and <literal>\</literal> are not special
       (making it more convenient for including things like shell
       code).</para>
-      See more info about this in the Nix manual <link
-xlink:href="https://nixos.org/nix/manual/#ssec-values">here</link>.
     </listitem>
   </varlistentry>
 
