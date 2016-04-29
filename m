From: "iarizc Leuname" <Notase.Cretagen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Manual: rephrase definition for indented strings
Date: Fri, 29 Apr 2016 18:10:32 +0000
Message-ID: <15086.patch.864c43c54720@nixpkgs.nixlore.dev>
In-Reply-To: <15086@nixpkgs.nixlore.dev>
References: <15086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15086/commits/864c43c5472055cdec382f74ed4ee4a217397f0b
X-GitHub-Login: NotaseCretagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #15076
---
 nixos/doc/manual/configuration/config-file.xml | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/configuration/config-file.xml b/nixos/doc/manual/configuration/config-file.xml
index 9b240979273d..645257687fd6 100644
--- a/nixos/doc/manual/configuration/config-file.xml
+++ b/nixos/doc/manual/configuration/config-file.xml
@@ -106,11 +106,15 @@ networking.extraHosts =
   '';
 </programlisting>
 
-      The main difference is that preceding whitespace is
-      automatically stripped from each line, and that characters like
+      The main difference is that it strips from each line
+      a number of spaces equal to the minimal indentation of
+      the string as a whole (disregarding the indentation of
+      empty lines), and that characters like
       <literal>"</literal> and <literal>\</literal> are not special
       (making it more convenient for including things like shell
       code).</para>
+      See more info about this in the Nix manual <link
+xlink:href="https://nixos.org/nix/manual/#ssec-values">here</link>.
     </listitem>
   </varlistentry>
 
