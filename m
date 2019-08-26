From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gettext doesn't build on unstable.
Date: Mon, 26 Aug 2019 02:54:14 +0000
Message-ID: <67474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67474
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
can't build gettext on nixos-unstable af9f401b9a438ec3f5bf0e8946a53b96f72599f5

**To Reproduce**
 nix build gettext -f channel:nixos-unstable

Result:
```

msgcat: Cannot convert from "ISO-8859-1" to "UTF-8". msgcat relies on iconv(). This version was built without iconv().
FAIL msgcat-2 (exit status: 1)

FAIL: msgcat-3
==============

msgcat: Cannot convert from "ISO-8859-1" to "UTF-8". msgcat relies on iconv(). This version was built without iconv().
FAIL msgcat-3 (exit status: 1)

FAIL: msgcat-4
==============

msgcat: Cannot convert from "ISO-8859-1" to "UTF-8". msgcat relies on iconv(). This version was built without iconv().
FAIL msgcat-4 (exit status: 1)

FAIL: msgcomm-4
===============

msgcomm: Cannot convert from "ASCII" to "ISO-8859-1". msgcomm relies on iconv(). This version was built without iconv().
FAIL msgcomm-4 (exit status: 1)

FAIL: msgcomm-5
===============

msgcomm: Cannot convert from "ASCII" to "ISO-8859-1". msgcomm relies on iconv(). This version was built without iconv().
FAIL msgcomm-5 (exit status: 1)

FAIL: msgcomm-6
===============

msgcomm: Cannot convert from "ASCII" to "ISO-8859-1". msgcomm relies on iconv(). This version was built without iconv().
FAIL msgcomm-6 (exit status: 1)

FAIL: msgcomm-7
===============

msgcomm: Cannot convert from "ASCII" to "ISO-8859-1". msgcomm relies on iconv(). This version was built without iconv().
FAIL msgcomm-7 (exit status: 1)

FAIL: msgcomm-16
================

msgcomm: Cannot convert from "ISO-8859-1" to "UTF-8". msgcomm relies on iconv(). This version was built without iconv().
FAIL msgcomm-16 (exit status: 1)

FAIL: msgconv-1
===============

msgconv: Cannot convert from "BIG5" to "UTF-8". msgconv relies on iconv(). This version was built without iconv().
FAIL msgconv-1 (exit status: 1)

FAIL: msgconv-2
===============

msgconv: Cannot convert from "UTF-8" to "BIG5". msgconv relies on iconv(). This version was built without iconv().
FAIL msgconv-2 (exit status: 1)

FAIL: msgconv-5
===============

msgconv: Cannot convert from "ISO-8859-1" to "UTF-8". msgconv relies on iconv(). This version was built without iconv().
FAIL msgconv-5 (exit status: 1)

FAIL: msgconv-6
===============

msgconv: Cannot convert from "UTF-8" to "ISO-8859-1". msgconv relies on iconv(). This version was built without iconv().
FAIL msgconv-6 (exit status: 1)

FAIL: msgconv-7
===============

msgconv: Cannot convert from "BIG5" to "UTF-8". msgconv relies on iconv(). This version was built without iconv().
FAIL msgconv-7 (exit status: 1)

FAIL: msgfilter-sr-latin-1
==========================

msgfilter: Cannot convert from "CP1251" to "UTF-8". msgfilter relies on iconv(). This version was built without iconv().
FAIL msgfilter-sr-latin-1 (exit status: 1)

FAIL: msgfilter-quote-1
=======================

FAIL msgfilter-quote-1 (exit status: 1)

FAIL: msgfmt-11
===============

FAIL msgfmt-11 (exit status: 1)

FAIL: msgfmt-13
===============

FAIL msgfmt-13 (exit status: 1)

FAIL: msgfmt-properties-1
=========================

msgcat: Cannot convert from "ASCII" to "UTF-8". msgcat relies on iconv(). This version was built without iconv().
FAIL msgfmt-properties-1 (exit status: 1)

FAIL: msgfmt-qt-1
=================

msgfmt: Cannot convert from "ISO-8859-2" to "UTF-8". msgfmt relies on iconv(). This version was built without iconv().
FAIL msgfmt-qt-1 (exit status: 1)

FAIL: msgmerge-14
=================

msgmerge: Cannot convert from "KOI8-R" to "UTF-8". msgmerge relies on iconv(). This version was built without iconv().
FAIL msgmerge-14 (exit status: 1)

FAIL: msgmerge-16
=================

msgmerge: Cannot convert from "ISO-8859-2" to "UTF-8". msgmerge relies on iconv(). This version was built without iconv().
FAIL msgmerge-16 (exit status: 1)

FAIL: msgmerge-compendium-1
===========================

msgmerge: Cannot convert from "ASCII" to "UTF-8". msgmerge relies on iconv(). This version was built without iconv().
FAIL msgmerge-compendium-1 (exit status: 1)

FAIL: msgmerge-compendium-2
===========================

msgmerge: Cannot convert from "ASCII" to "UTF-8". msgmerge relies on iconv(). This version was built without iconv().
FAIL msgmerge-compendium-2 (exit status: 1)

FAIL: msgmerge-compendium-3
===========================

msgmerge: Cannot convert from "ASCII" to "UTF-8". msgmerge relies on iconv(). This version was built without iconv().
FAIL msgmerge-compendium-3 (exit status: 1)

FAIL: msgmerge-compendium-6
===========================

msgconv: Cannot convert from "ASCII" to "UTF-8". msgconv relies on iconv(). This version was built without iconv().
msgconv: Cannot convert from "EUC-KR" to "UTF-8". msgconv relies on iconv(). This version was built without iconv().
msgconv: Cannot convert from "EUC-KR" to "UTF-8". msgconv relies on iconv(). This version was built without iconv().
msgmerge: error while opening "mm-ko-comp.utf-8.po" for reading: No such file or directory
FAIL msgmerge-compendium-6 (exit status: 1)

SKIP: msgunfmt-csharp-1
=======================

Skipping test: configured with --disable-csharp
SKIP msgunfmt-csharp-1 (exit status: 77)

SKIP: msgunfmt-java-1
=====================

Skipping test: Java compiler or jar not found
SKIP msgunfmt-java-1 (exit status: 77)

FAIL: msgunfmt-properties-1
===========================

msgunfmt: Cannot convert from "ASCII" to "UTF-8". msgunfmt relies on iconv(). This version was built without iconv().
FAIL msgunfmt-properties-1 (exit status: 1)

SKIP: msgunfmt-tcl-1
====================

Skipping test: tclsh not found or Tcl too old
SKIP msgunfmt-tcl-1 (exit status: 77)

FAIL: msguniq-4
===============

msgcat: Cannot convert from "ISO-8859-1" to "UTF-8". msgcat relies on iconv(). This version was built without iconv().
FAIL msguniq-4 (exit status: 1)

SKIP: recode-sr-latin-1
=======================

Skipping test: no french UTF-8 locale is supported
SKIP recode-sr-latin-1 (exit status: 77)

SKIP: recode-sr-latin-2
=======================

Skipping test: no japanese EUC-JP locale is supported
SKIP recode-sr-latin-2 (exit status: 77)

FAIL: xgettext-5
================

xgettext: Cannot convert from "ISO-8859-2" to "UTF-8". xgettext relies on iconv(). This version was built without iconv().
FAIL xgettext-5 (exit status: 1)

FAIL: xgettext-8
================

xgettext: Cannot convert from "ISO-8859-1" to "UTF-8". xgettext relies on iconv(). This version was built without iconv().
FAIL xgettext-8 (exit status: 1)

SKIP: xgettext-c-19
===================

err1.c:2: warning: invalid Unicode character
./xgettext-c-19: line 31: iconv: command not found
Skipping test: iconv does not work for EUC-JP
SKIP xgettext-c-19 (exit status: 77)

FAIL: xgettext-java-2
=====================

FAIL xgettext-java-2 (exit status: 1)

FAIL: xgettext-perl-2
=====================

xgettext: Cannot convert from "ISO-8859-1" to "UTF-8". xgettext relies on iconv(). This version was built without iconv().
1,25d0
< # SOME DESCRIPTIVE TITLE.
< # Copyright (C) YEAR THE PACKAGE'S COPYRIGHT HOLDER
< # This file is distributed under the same license as the PACKAGE package.
< # FIRST AUTHOR <EMAIL@ADDRESS>, YEAR.
< #
< #, fuzzy
< msgid ""
< msgstr ""
< "Project-Id-Version: PACKAGE VERSION\n"
< "Report-Msgid-Bugs-To: \n"
< "PO-Revision-Date: YEAR-MO-DA HO:MI+ZONE\n"
< "Last-Translator: FULL NAME <EMAIL@ADDRESS>\n"
< "Language-Team: LANGUAGE <LL@li.org>\n"
< "Language: \n"
< "MIME-Version: 1.0\n"
< "Content-Type: text/plain; charset=UTF-8\n"
< "Content-Transfer-Encoding: 8bit\n"
<
< #: xg-pl-2.pl:2
< msgid "Böse Bübchen - wo sind sie bloß?"
< msgstr ""
<
< #: xg-pl-2.pl:4
< msgid "Die europäische Währung ist €.\n"
< msgstr ""
FAIL xgettext-perl-2 (exit status: 1)

FAIL: xgettext-python-3
=======================

xgettext: Cannot convert from "EUC-JP" to "UTF-8". xgettext relies on iconv(). This version was built without iconv().
FAIL xgettext-python-3 (exit status: 1)

SKIP: format-c-5
================

Skipping test: locale fa_IR not supported
SKIP format-c-5 (exit status: 77)

FAIL: format-sh-1
=================

xgettext: Cannot convert from "ISO-8859-1" to "UTF-8". xgettext relies on iconv(). This version was built without iconv().
FAIL format-sh-1 (exit status: 1)

SKIP: lang-c
============

Skipping test: no french locale is supported
SKIP lang-c (exit status: 77)

SKIP: lang-c++
==============

Skipping test: no french locale is supported
SKIP lang-c++ (exit status: 77)

SKIP: lang-objc
===============

Skipping test: Objective C compiler not found
SKIP lang-objc (exit status: 77)

SKIP: lang-sh
=============

Skipping test: no french locale is supported
SKIP lang-sh (exit status: 77)

SKIP: lang-bash
===============

Skipping test: no french locale is supported
SKIP lang-bash (exit status: 77)

SKIP: lang-python-1
===================

Skipping test: python not found
SKIP lang-python-1 (exit status: 77)

SKIP: lang-python-2
===================

Skipping test: python not found
SKIP lang-python-2 (exit status: 77)

SKIP: lang-clisp
================

Skipping test: clisp not found
SKIP lang-clisp (exit status: 77)

SKIP: lang-librep
=================

Skipping test: rep not found
SKIP lang-librep (exit status: 77)

SKIP: lang-guile
================

Skipping test: guile not found
SKIP lang-guile (exit status: 77)

SKIP: lang-smalltalk
====================

Skipping test: gst not found
SKIP lang-smalltalk (exit status: 77)

SKIP: lang-java
===============

Skipping test: Java compiler or jar not found
SKIP lang-java (exit status: 77)

SKIP: lang-csharp
=================

Skipping test: configured with --disable-csharp
SKIP lang-csharp (exit status: 77)

SKIP: lang-gawk
===============

Skipping test: no french locale is supported
SKIP lang-gawk (exit status: 77)

SKIP: lang-pascal
=================

Skipping test: Pascal compiler ppc386 or ppcx64 not found
SKIP lang-pascal (exit status: 77)

FAIL: lang-tcl
==============

msgfmt: Cannot convert from "ISO-8859-1" to "UTF-8". msgfmt relies on iconv(). This version was built without iconv().
FAIL lang-tcl (exit status: 1)

SKIP: lang-perl-1
=================

Skipping test: perl package Locale::Messages is not installed
SKIP lang-perl-1 (exit status: 77)

SKIP: lang-perl-2
=================

Skipping test: perl package libintl-perl is not installed
SKIP lang-perl-2 (exit status: 77)

SKIP: lang-php
==============

Skipping test: php not found
SKIP lang-php (exit status: 77)

SKIP: lang-lua
==============

Skipping test: lua not found
SKIP lang-lua (exit status: 77)

SKIP: lang-javascript
=====================

Skipping test: gjs not found
SKIP lang-javascript (exit status: 77)

SKIP: lang-vala
===============

Skipping test: valac not found
SKIP lang-vala (exit status: 77)

SKIP: autopoint-3
=================

Skipping test: libtoolize not found
SKIP autopoint-3 (exit status: 77)

============================================================================
Testsuite summary for gettext-tools 0.19.8.1
============================================================================
# TOTAL: 413
# PASS:  345
# SKIP:  34
# XFAIL: 0
# FAIL:  34
# XPASS: 0
# ERROR: 0
============================================================================
See tests/test-suite.log
Please report to bug-gnu-gettext@gnu.org
============================================================================

```
on linux libiconv isn't added to buildInputs (because it's linked by default I suppose). There doesn't seem to be any recent change in gettext either so it's something else.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67474
