From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/doc/manual: xmllint validation barfs nonsense with a tag typo
Date: Mon, 20 Nov 2017 10:46:38 +0000
Message-ID: <31856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31856
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I add a piece of documentation and mistype a tag, for example (note the `<replacable></replacable>`):
```
  <varlistentry>
    <term><varname>types.foo</varname> <replacable>containerType</replacable></term>
    <listitem>foobar is bazfoo</listitem>
  </varlistentry>
```
the manual validation outputs complete garbage:
```
manual-combined.xml:4863: element para: Relax-NG validity error : Did not expect element para there
  4859	<chapter xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink" xmlns:xi="http://www.w3.org/2001/XInclude" version="5.0" xml:id="sec-writing-modules">
  4860	
  4861	<title>Writing NixOS Modules</title>
  4862	
  4863	<para>NixOS has a modular system for declarative configuration.  This
  4864	system combines multiple <emphasis>modules</emphasis> to produce the
  4865	full system configuration.  One of the modules that constitute the

manual-combined.xml:5027: element section: Relax-NG validity error : Did not expect element section there
  5023	}
  5024	</programlisting>
  5025	</example>
  5026	
  5027	<section xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink" xmlns:xi="http://www.w3.org/2001/XInclude" version="5.0" xml:id="sec-option-declarations">
  5028	
  5029	<title>Option Declarations</title>

manual-combined.xml:5027: element section: Relax-NG validity error : Element chapter has extra content: section
  5023	}
  5024	</programlisting>
  5025	</example>
  5026	
  5027	<section xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink" xmlns:xi="http://www.w3.org/2001/XInclude" version="5.0" xml:id="sec-option-declarations">
  5028	
  5029	<title>Option Declarations</title>

manual-combined.xml:4859: element chapter: Relax-NG validity error : Element part has extra content: chapter
  4855	in <filename>nixos/</filename> as packages.</para>
  4856	-->
  4857	
  4858	</chapter>
  4859	<chapter xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink" xmlns:xi="http://www.w3.org/2001/XInclude" version="5.0" xml:id="sec-writing-modules">
  4860	
  4861	<title>Writing NixOS Modules</title>

manual-combined.xml:4: element info: Relax-NG validity error : Element book has extra content: info
     1	<?xml version="1.0"?>
     2	<book xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink" xmlns:xi="http://www.w3.org/2001/XInclude" version="5.0" xml:id="book-nixos-manual">
     3	
     4	  <info>
     5	    <title>NixOS Manual</title>
     6	    <subtitle>Version 18.03</subtitle>
     7	  </info>

manual-combined.xml fails to validate
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31856
