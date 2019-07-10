From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapTools.makeSnap: init
Date: Wed, 10 Jul 2019 03:40:50 +0000
Message-ID: <63457.c509894937@nixpkgs.nixlore.dev>
In-Reply-To: <63457@nixpkgs.nixlore.dev>
References: <63457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63457#issuecomment-509894937
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR [broke the manual build](https://hydra.nixos.org/build/95979020/nixlog/1) (I think).

```
[...]
warning: failed to load external entity "../pkgs/build-support/snap/example-hello.nix"
functions/snaptools.xml:41: element include: XInclude error : could not load ../pkgs/build-support/snap/example-hello.nix, and no fallback was found
warning: failed to load external entity "../pkgs/build-support/snap/example-firefox.nix"
functions/snaptools.xml:60: element include: XInclude error : could not load ../pkgs/build-support/snap/example-firefox.nix, and no fallback was found
jing doc-support/result/docbook.rng manual-full.xml
/build/doc/manual-full.xml:13541:98: error: element "xi:include" not allowed here; expected the element end-tag, text or element "abbrev", "accel", "acronym", "alt", "anchor", "annotation", "application", "author", "biblioref", "citation", "citebiblioid", "citerefentry", "citetitle", "classname", "co", "code", "command", "computeroutput", "constant", "coref", "database", "date", "editor", "email", "emphasis", "envar", "errorcode", "errorname", "errortext", "errortype", "exceptionname", "filename", "firstterm", "footnote", "footnoteref", "foreignphrase", "function", "glossterm", "guibutton", "guiicon", "guilabel", "guimenu", "guimenuitem", "guisubmenu", "hardware", "indexterm", "info", "initializer", "inlineequation", "inlinemediaobject", "interfacename", "jobtitle", "keycap", "keycode", "keycombo", "keysym", "lineannotation", "link", "literal", "markup", "menuchoice", "methodname", "modifier", "mousebutton", "nonterminal", "olink", "ooclass", "ooexception", "oointerface", "option", "optional", "org", "orgname", "package", "parameter", "person", "personname", "phrase", "productname", "productnumber", "prompt", "property", "quote", "remark", "replaceable", "returnvalue", "shortcut", "subscript", "superscript", "symbol", "systemitem", "tag", "termdef", "textobject", "token", "trademark", "type", "uri", "userinput", "varname", "wordasword" or "xref"
/build/doc/manual-full.xml:13560:100: error: element "xi:include" not allowed here; expected the element end-tag, text or element "abbrev", "accel", "acronym", "alt", "anchor", "annotation", "application", "author", "biblioref", "citation", "citebiblioid", "citerefentry", "citetitle", "classname", "co", "code", "command", "computeroutput", "constant", "coref", "database", "date", "editor", "email", "emphasis", "envar", "errorcode", "errorname", "errortext", "errortype", "exceptionname", "filename", "firstterm", "footnote", "footnoteref", "foreignphrase", "function", "glossterm", "guibutton", "guiicon", "guilabel", "guimenu", "guimenuitem", "guisubmenu", "hardware", "indexterm", "info", "initializer", "inlineequation", "inlinemediaobject", "interfacename", "jobtitle", "keycap", "keycode", "keycombo", "keysym", "lineannotation", "link", "literal", "markup", "menuchoice", "methodname", "modifier", "mousebutton", "nonterminal", "olink", "ooclass", "ooexception", "oointerface", "option", "optional", "org", "orgname", "package", "parameter", "person", "personname", "phrase", "productname", "productnumber", "prompt", "property", "quote", "remark", "replaceable", "returnvalue", "shortcut", "subscript", "superscript", "symbol", "systemitem", "tag", "termdef", "textobject", "token", "trademark", "type", "uri", "userinput", "varname", "wordasword" or "xref"
make: *** [Makefile:29: validate] Error 1
builder for '/nix/store/xlnk7zwx55yccml3kq718c0ayjlii5hd-nixpkgs-manual.drv' failed with exit code 2
```
