From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/doc/manual: xmllint validation barfs nonsense with a tag typo
Date: Wed, 25 Apr 2018 15:35:49 +0000
Message-ID: <31856.c384331581@nixpkgs.nixlore.dev>
In-Reply-To: <31856@nixpkgs.nixlore.dev>
References: <31856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31856#issuecomment-384331581
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Three Tips:

1. Setup Emacs like this: https://github.com/nixos/nix-pills#development and then you'll get nice errors:

![2018-04-25-111033_1101x126_scrot](https://user-images.githubusercontent.com/76716/39254949-5d88eefc-4879-11e8-8833-d53550c78324.png)

**note: the above red sections (other than replacable) are red because I put it in a place totally inappropriate for a varlistentry :)**

2. `nix-env -iA nixpkgs.docbook5` then use jetbrains.idea-community, and go to File -> Settings -> Languages & Frameworks -> Schemas and DTDs -> green :heavy_plus_sign: on the right -> URI: http://docbook.org/ns/docbook, File: /home/grahamc/.nix-profile/share/xml/docbook-5.0/xsd/docbook.xsd **note: pretty sure this has to be the absolute path, not ~/...**

![2018-04-25-111958_771x115_scrot](https://user-images.githubusercontent.com/76716/39255474-a012cba2-487a-11e8-9dc9-4e0b112b0401.png)

3. xmloscopy, **_NOTE: Do not commit this patch! we do not want NixOS's build depending upon java!_**
```diff
diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
index 0e4b3186841..1f0fd34e236 100644
--- a/nixos/doc/manual/default.nix
+++ b/nixos/doc/manual/default.nix
@@ -140,12 +140,14 @@ let
 
   manual-combined = runCommand "nixos-manual-combined"
     { inherit sources;
-      buildInputs = [ libxml2 libxslt ];
+      buildInputs = [ libxml2 libxslt xmloscopy ];
       meta.description = "The NixOS manual as plain docbook XML";
     }
     ''
       ${copySources}
 
+      xmloscopy --docbook5 ./manual.xml ./manual-combined.xml
+
       xmllint --xinclude --output ./manual-combined.xml ./manual.xml
       xmllint --xinclude --noxincludenode \
          --output ./man-pages-combined.xml ./man-pages.xml
```
then:
```
grahamc@Morbo> nix-build ./release.nix -A manual.x86_64-linux
these derivations will be built:
  /nix/store/3z2s0xafcan58iyvy9wcxi625rcxlnkc-nixos-manual-combined.drv
  /nix/store/2zc8icm42zbpkpbic51jrm3i4i9x7v79-manual-olinkdb.drv
  /nix/store/7rd36x9iwggrfh0wkamrjz279g0llj0i-nixos-manual.drv
building '/nix/store/3z2s0xafcan58iyvy9wcxi625rcxlnkc-nixos-manual-combined.drv'...
    Feasability check on files without xincludes...

A document is feasibly valid if it could be transformed into a valid
document by inserting any number of attributes and child elements
anywhere in the tree.

This is equivalent to pretending every element is optional.

This option may be useful while a document is still under
construction.

This option also disables checking that references are valid.
./release-notes/rl-1310.xml: Not feasibly valid:
Line 9:
     6
     7  <title>Release 13.10 (“Aardvark”, 2013/10/31)</title>
     8
     9  <para>This <replacable>foo</replacable> is the first stable release branch of NixOS.</para>
    10
    11  </section>
     error: element "replacable" not
    allowed anywhere; expected the
    element end-tag, text or element
    "abbrev", "accel", "acronym",
    "address", "alt", "anchor",
    "annotation", "application", "author",
    "bibliolist", "biblioref",
    "blockquote", "bridgehead",
    "calloutlist", "caution", "citation",
    "citebiblioid", "citerefentry",
    "citetitle", "classname",
    "classsynopsis", "cmdsynopsis", "code",
    "command", "computeroutput",
    "constant", "constraintdef",
    "constructorsynopsis", "coref",
    "database", "date",
    "destructorsynopsis", "editor",
    "email", "emphasis", "envar",
    "epigraph", "equation", "errorcode",
    "errorname", "errortext", "errortype",
    "example", "exceptionname",
    "fieldsynopsis", "figure", "filename",
    "firstterm", "footnote", "footnoteref",
    "foreignphrase", "funcsynopsis",
    "function", "glosslist", "glossterm",
    "guibutton", "guiicon", "guilabel",
    "guimenu", "guimenuitem", "guisubmenu",
    "hardware", "important", "indexterm",
    "informalequation", "informalexample",
    "informalfigure", "informaltable",
    "initializer", "inlineequation",
    "inlinemediaobject", "interfacename",
    "itemizedlist", "jobtitle", "keycap",
    "keycode", "keycombo", "keysym",
    "link", "literal", "literallayout",
    "markup", "mediaobject", "menuchoice",
    "methodname", "methodsynopsis",
    "modifier", "mousebutton", "msgset",
    "nonterminal", "note", "olink",
    "ooclass", "ooexception",
    "oointerface", "option", "optional",
    "orderedlist", "org", "orgname",
    "package", "parameter", "person",
    "personname", "phrase", "procedure",
    "productionset", "productname",
    "productnumber", "programlisting",
    "programlistingco", "prompt",
    "property", "qandaset", "quote",
    "remark", "replaceable", "returnvalue",
    "revhistory", "screen", "screenco",
    "screenshot", "segmentedlist",
    "shortcut", "sidebar", "simplelist",
    "subscript", "superscript", "symbol",
    "synopsis", "systemitem", "table",
    "tag", "task", "termdef", "tip",
    "token", "trademark", "type", "uri",
    "userinput", "variablelist", "varname",
    "warning", "wordasword" or "xref"



./release-notes/rl-1404.xml: OK
./release-notes/rl-1412.xml: OK
```
though this last option isn't ideal yet because of some issues with the way the XML is built, it produces this erroneous error:
```
./options-db.xml: Not feasibly valid:
Line 3:
     1  <?xml version="1.0" encoding="UTF-8"?>
     2
     3    <variablelist xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink"><varlistentry><term xlink:href="#opt-boot.enableContainers" xml:id="opt-boot.enableContainers"><option>boot.enableContainers</option></term><listitem><para>Whether to enable support for nixos containers.
     4  </para><para><emphasis>Type:</emphasis> boolean</para><para><emphasis>Default:</emphasis> <literal>
     5          true
     6        </literal></para><para><emphasis>Declared by:</emphasis></para><simplelist><member><filename xlink:href="https://github.com/NixOS/nixpkgs/blob/release-18.03/nixos/modules/virtualisation/containers.nix">
     error: element "variablelist" not
    allowed here; expected element
    "acknowledgements", "appendix",
    "article", "bibliography", "book",
    "chapter", "colophon", "dedication",
    "glossary", "index", "para", "part",
    "preface", "refentry", "reference",
    "refsect1", "refsect2", "refsect3",
    "refsection", "sect1", "sect2",
    "sect3", "sect4", "sect5", "section",
    "set", "setindex" or "toc"


```
