From: "iarizc Leuname" <Notase.Cretagen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Manual: rephrase definition for indented strings
Date: Sat, 30 Apr 2016 14:05:25 +0000
Message-ID: <15105.patch.7e32b83d779f@nixpkgs.nixlore.dev>
In-Reply-To: <15105@nixpkgs.nixlore.dev>
References: <15105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15105/commits/7e32b83d779fec08fa055ece6bd936f9efa929a4
X-GitHub-Login: NotaseCretagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #15076
---
 nixos/doc/manual/configuration/config-file.xml | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/configuration/config-file.xml b/nixos/doc/manual/configuration/config-file.xml
index 9b240979273d..3d1cdaf4c4ab 100644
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
-      code).</para>
+      code).
+      See more info about this in the Nix manual <link
+      xlink:href="https://nixos.org/nix/manual/#ssec-values">here</link>.</para>
     </listitem>
   </varlistentry>
 
