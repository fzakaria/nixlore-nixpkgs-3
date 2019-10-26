From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: What to do when docbook generation complains about needing I/O during builds
Date: Sat, 26 Oct 2019 22:44:01 +0000
Message-ID: <72055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72055
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For posterity, if you see during a sandboxed `nix-build`:

```
I/O error : Attempt to load network entity http://docbook.sourceforge.net/release/xsl/current/manpages/docbook.xsl
warning: failed to load external entity "http://docbook.sourceforge.net/release/xsl/current/manpages/docbook.xsl"
```

then you need to add to your compile-time dependencies (`nativeBuildInputs`):

```
docbook5
docbook_xsl
docbook_xsl_ns
```

If you further get something like:

```
I/O error : Attempt to load network entity http://www.oasis-open.org/docbook/xml/4.2/docbookx.dtd
../man/sd_bus_message_append_basic.xml:3: warning: failed to load external entity "http://www.oasis-open.org/docbook/xml/4.2/docbookx.dtd"
"http://www.oasis-open.org/docbook/xml/4.2/docbookx.dtd">
```

then you have to further add

```
docbook_xml_dtd_42
```

in this case `_42` for the version in the error message `4.2`, you may have to adjust the version.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72055
