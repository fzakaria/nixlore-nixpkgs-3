From: "jmitchell" <jmitchell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS manual: docbook schema configuration uses missing path
Date: Sun, 16 Apr 2017 19:22:01 +0000
Message-ID: <24959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24959
X-GitHub-Login: jmitchell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

While following the instructions in the manual to [support DocBook 5 XML editing in Emacs](https://nixos.org/nixos/manual/index.html#sec-emacs-docbook-xml) I discovered the recommended schema configuration doesn't work when `docbook5` is installed via `environment.systemPackages`. Specifically, `/run/current-system/sw/share/xml/docbook-5.0/rng/docbookxi.rnc` doesn't exist.

### Steps to reproduce

1. add `docbook5` to `environment.systemPackages` in `/etc/nixos/configuration.nix`
2. run `nixos-rebuild switch`
3. add `(add-to-list 'rng-schema-locating-files "~/.emacs.d/schemas.xml")` to Emacs configuration
4. write the following to `~/.emacs.d/schemas.xml`
```
<?xml version="1.0"?>
<locatingRules xmlns="http://thaiopensource.com/ns/locating-rules/1.0">
  <namespace ns="http://docbook.org/ns/docbook"
             uri="/run/current-system/sw/share/xml/docbook-5.0/rng/docbookxi.rnc"/>
</locatingRules>
```
5. open `$NIXPKGS/doc/manual.xml` in Emacs.
6. go to `*Messages*` buffer and see the following error:
```
File mode specification error: (file-error Opening input file No such file or directory /run/current-system/sw/share/xml/docbook-5.0/rng/docbookxi.rnc)
```
7. notice that `/run/current-system/sw/share` has no `xml` directory.

## Workaround

Use the other suggested approach where `docbook5` is installed ad-hoc and the `docbookxi.rnc` path in the `schemas.xml` points to user profile instead.

## Technical details

* System: 17.03.945.5acb454e2a (Gorilla)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: "17.03.945.5acb454e2a"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24959
