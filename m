From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: locatingRules for DocBook on emacs
Date: Sat, 07 Sep 2019 00:31:32 +0000
Message-ID: <68236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68236
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [emacs DocBook config from Nix Pills](https://github.com/NixOS/nix-pills#development), which was copied to [the wiki](https://nixos.wiki/wiki/Docbook_Editor_Configuration) match the schema based on elements, not the namespace. That is suspicious, given that we use DocBook 5 which is namespace aware. Should not we use something like this instead:
```xml
<locatingRules xmlns="http://thaiopensource.com/ns/locating-rules/1.0">
  <namespace ns="http://docbook.org/ns/docbook" uri="${docbook5}/xml/rng/docbook/docbookxi.rnc"/>
</locatingRules>
```
cc @grahamc

**Edit:** We even have this https://nixos.org/nixos/manual/index.html#sec-emacs-docbook-xml in the manual, which looks more correct. Though, it relies on profile paths, which is not a good idea: https://github.com/NixOS/nixpkgs/issues/24959

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68236
