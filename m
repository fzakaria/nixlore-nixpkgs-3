From: "Paul Joubert" <paul@trespaul.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/19] doc: fix heading hierarchies
Date: Wed, 23 Dec 2026 14:32:02 +0000
Message-ID: <606438.patch.693af8f3738e@nixpkgs.nixlore.dev>
In-Reply-To: <606438@nixpkgs.nixlore.dev>
References: <606438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606438/commits/693af8f3738e6ad5fce1574360cb340ea7037f27
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223143202.rJDn6QUQ6a2YE-nsF3WJY1ZWUyvVLwfxo6e_sh01SN0@z>

---
 doc/README.md | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/doc/README.md b/doc/README.md
index dd961ffa4d09..cc1cf4f81007 100644
--- a/doc/README.md
+++ b/doc/README.md
@@ -267,11 +267,11 @@ As per [RFC 0072](https://github.com/NixOS/rfcs/pull/72), documentation is writt
 Additional syntax extensions are available, all of which can be used in NixOS option documentation.
 The following extensions are currently used:
 
-#### Tables
+### Tables
 
 Tables, using the [GitHub-flavored Markdown syntax](https://github.github.com/gfm/#tables-extension-).
 
-#### Anchors
+### Anchors
 
 Explicitly defined **anchors** on headings, to allow linking to sections.
 These should be always used, to ensure the anchors can be linked even when the heading text changes, and to prevent conflicts between [automatically assigned identifiers](https://github.com/jgm/commonmark-hs/blob/master/commonmark-extensions/test/auto_identifiers.md).
@@ -285,7 +285,7 @@ It uses the widely compatible [header attributes](https://github.com/jgm/commonm
 > [!Note]
 > NixOS option documentation does not support headings in general.
 
-#### Inline Anchors
+### Inline Anchors
 
 Allow linking to an arbitrary place in the text (e.g. individual list items, sentences…).
 
@@ -295,19 +295,19 @@ They are defined using a hybrid of the link syntax with the attributes syntax kn
 - []{#ssec-gnome-hooks-glib} `glib` setup hook will populate `GSETTINGS_SCHEMAS_PATH` and then `wrapGApps*` hook will prepend it to `XDG_DATA_DIRS`.
 ```
 
-#### Automatic links
+### Automatic links
 
 If you **omit a link text** for a link pointing to a section, the text will be substituted automatically.
 For example `[](#chap-contributing)`.
 
 This syntax is taken from [MyST](https://myst-parser.readthedocs.io/en/latest/using/syntax.html#targets-and-cross-referencing).
 
-#### HTML
+### HTML
 
 Inlining HTML is not allowed.
 Parts of the documentation get rendered to various non-HTML formats, such as man pages in the case of NixOS manual.
 
-#### Roles
+### Roles
 
 If you want to link to a man page, you can use `` {manpage}`nix.conf(5)` ``.
 The references will turn into links when a mapping exists in [`doc/manpage-urls.json`](./manpage-urls.json).
@@ -325,7 +325,7 @@ The values will be formatted as inline `<code>` elements.
 
 These literal kinds are used mostly in NixOS option documentation.
 
-#### Admonitions
+### Admonitions
 
 Set off from the text to bring attention to something.
 
@@ -358,7 +358,7 @@ Text for the example.
 :::
 ```
 
-#### [Definition lists](https://github.com/jgm/commonmark-hs/blob/master/commonmark-extensions/test/definition_lists.md)
+### [Definition lists](https://github.com/jgm/commonmark-hs/blob/master/commonmark-extensions/test/definition_lists.md)
 
 For defining a group of terms:
 
@@ -370,7 +370,7 @@ Watermelon
 :   Green fruit with red flesh
 ```
 
-#### Examples
+### Examples
 
 To define a referenceable figure use the following fencing:
 
@@ -405,7 +405,7 @@ To define a referenceable figure use the following fencing:
 Defining figures through the `figure` fencing class adds them to a `List of Figures` after the `Table of Contents`.
 Though this is not shown in the rendered documentation on nixos.org.
 
-#### Footnotes
+### Footnotes
 
 To add a footnote explanation, use the following syntax:
 
@@ -415,7 +415,7 @@ Sometimes it's better to add context [^context] in a footnote.
 [^context]: This explanation will be rendered at the end of the chapter.
 ```
 
-#### Inline comments
+### Inline comments
 
 Inline comments are supported with following syntax:
 
@@ -425,7 +425,7 @@ Inline comments are supported with following syntax:
 
 The comments will not be rendered in the rendered HTML.
 
-#### Link reference definitions
+### Link reference definitions
 
 Links can reference a label, for example, to make the link target reusable:
 
@@ -439,7 +439,7 @@ Reference links can also be used to [shorten URLs][url-id] and keep the markdown
 
 This syntax is taken from [CommonMark](https://spec.commonmark.org/0.30/#link-reference-definitions).
 
-#### Typographic replacements
+### Typographic replacements
 
 Typographic replacements are enabled.
 Check the [list of possible replacement patterns](https://github.com/executablebooks/markdown-it-py/blob/3613e8016ecafe21709471ee0032a90a4157c2d1/markdown_it/rules_core/replacements.py#L1-L15).
