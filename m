From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: Split paras by \n\n in option descriptions
Date: Sun, 02 Sep 2018 06:16:53 +0000
Message-ID: <45930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45930
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What annoyed me for a long time was the fact, that in order to break into a new paragraph, you need to insert `</para><para>` in the description attribute of an option.

Now we will automatically create `<para/>` elements for every block that is separated by two consecutive newlines.

I first tried to do this within `options-to-docbook.xsl`, but it [turns out](https://www.mhonarc.org/archive/html/xsl-list/2012-09/msg00319.html) that this isn't directly possible with XSLT 1.0, so I added another XSLT file that postprocesses the option descriptions that are now enclosed in `<nixos:option-description/>` by `options-to-docbook.xsl`.

The splitting itself is a bit more involved, because we can't simply split on every `\n\n` because we'd also split text nodes of elements, for example:
```xml
<screen><![CDATA[

  one line

  another one

]]></screen>
```
This would create one `<para/>` element for `one line` and another for `another line`, which we obviously don't want because `<screen/>` is used to display verbatim contents of what a user is seeing on the screen.

So what we do instead is splitting **only** the top-level text nodes within the outermost `<para/>` and leave all elements as-is. If there are more than one `<para/>` elements at the top-level, we simply don't process it at all, because the description then already contains `</para><para>`.

Cc: @edolstra, @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45930
base-commit: 953b77f07be3c1fdef3552ee98c5d26accdde4c1
