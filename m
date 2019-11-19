From: "lavoiesl" <lavoiesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to build libgda on darwin due to itstool error
Date: Tue, 19 Nov 2019 14:50:37 +0000
Message-ID: <73762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73762
X-GitHub-Login: lavoiesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**To Reproduce**
Steps to reproduce the behavior:
```
nix-env -i libgda
```
```
...
2 warnings generated.
  CC       browser-stock-icons.lo
  CC       text-search.lo
  ITMRG  gda-browser-5.0.appdata.xml
  ITMRG  gda-browser-5.0.desktop
  CC       tool-utils.lo
  CC       config-info.lo
  CCLD     libbrowser.la
  CCLD     gda-browser-5.0
make[3]: Leaving directory '/private/var/folders/qb/12dl_nvs3hl9m69qrqlxy3_40000gn/T/nix-build-libgda-5.2.9.drv-0/libgda-5.2.9/tools/browser'
Making all in doc
make[3]: Entering directory '/private/var/folders/qb/12dl_nvs3hl9m69qrqlxy3_40000gn/T/nix-build-libgda-5.2.9.drv-0/libgda-5.2.9/tools/browser/doc'
make[3]: Nothing to be done for 'all'.
make[3]: Leaving directory '/private/var/folders/qb/12dl_nvs3hl9m69qrqlxy3_40000gn/T/nix-build-libgda-5.2.9.drv-0/libgda-5.2.9/tools/browser/doc'
Making all in help
make[3]: Entering directory '/private/var/folders/qb/12dl_nvs3hl9m69qrqlxy3_40000gn/T/nix-build-libgda-5.2.9.drv-0/libgda-5.2.9/tools/browser/help'
  GEN      cs/cs.mo
  GEN      es/es.mo
  GEN      gl/gl.mo
  GEN      id/id.mo
  GEN      pt_BR/pt_BR.mo
  GEN      sl/sl.mo
  GEN      zh_CN/zh_CN.mo
  GEN    cs/
/nix/store/rr6hg4mq1q2banx6b24ij1bskpm4sphw-itstool-2.0.6/bin/itstool: line 19: from: command not found
/nix/store/rr6hg4mq1q2banx6b24ij1bskpm4sphw-itstool-2.0.6/bin/itstool: line 20: from: command not found
/nix/store/rr6hg4mq1q2banx6b24ij1bskpm4sphw-itstool-2.0.6/bin/itstool: line 25: import: command not found
/nix/store/rr6hg4mq1q2banx6b24ij1bskpm4sphw-itstool-2.0.6/bin/itstool: line 26: import: command not found
/nix/store/rr6hg4mq1q2banx6b24ij1bskpm4sphw-itstool-2.0.6/bin/itstool: line 27: import: command not found
/nix/store/rr6hg4mq1q2banx6b24ij1bskpm4sphw-itstool-2.0.6/bin/itstool: line 28: import: command not found
/nix/store/rr6hg4mq1q2banx6b24ij1bskpm4sphw-itstool-2.0.6/bin/itstool: line 29: import: command not found
/nix/store/rr6hg4mq1q2banx6b24ij1bskpm4sphw-itstool-2.0.6/bin/itstool: line 30: import: command not found
/nix/store/rr6hg4mq1q2banx6b24ij1bskpm4sphw-itstool-2.0.6/bin/itstool: line 31: import: command not found
/nix/store/rr6hg4mq1q2banx6b24ij1bskpm4sphw-itstool-2.0.6/bin/itstool: line 32: import: command not found
/nix/store/rr6hg4mq1q2banx6b24ij1bskpm4sphw-itstool-2.0.6/bin/itstool: line 33: import: command not found
/nix/store/rr6hg4mq1q2banx6b24ij1bskpm4sphw-itstool-2.0.6/bin/itstool: line 34: import: command not found
/nix/store/rr6hg4mq1q2banx6b24ij1bskpm4sphw-itstool-2.0.6/bin/itstool: line 36: PY3: command not found
/nix/store/rr6hg4mq1q2banx6b24ij1bskpm4sphw-itstool-2.0.6/bin/itstool: line 39: syntax error near unexpected token `('
/nix/store/rr6hg4mq1q2banx6b24ij1bskpm4sphw-itstool-2.0.6/bin/itstool: line 39: `    def ustr(s, encoding=None):'
make[3]: *** [Makefile:722: cs/cs.stamp] Error 2
make[3]: Leaving directory '/private/var/folders/qb/12dl_nvs3hl9m69qrqlxy3_40000gn/T/nix-build-libgda-5.2.9.drv-0/libgda-5.2.9/tools/browser/help'
make[2]: *** [Makefile:1098: all-recursive] Error 1
make[2]: Leaving directory '/private/var/folders/qb/12dl_nvs3hl9m69qrqlxy3_40000gn/T/nix-build-libgda-5.2.9.drv-0/libgda-5.2.9/tools/browser'
make[1]: *** [Makefile:923: all-recursive] Error 1
make[1]: Leaving directory '/private/var/folders/qb/12dl_nvs3hl9m69qrqlxy3_40000gn/T/nix-build-libgda-5.2.9.drv-0/libgda-5.2.9/tools'
make: *** [Makefile:737: all-recursive] Error 1
```
**Additional context**
It looks like the itstool is being called with the wrong python.

Weirdly enough, the shebang looks right. If I call the tool directly, it works:
```
$ /nix/store/rr6hg4mq1q2banx6b24ij1bskpm4sphw-itstool-2.0.6/bin/itstool
msgid ""
msgstr ""
"Project-Id-Version: PACKAGE VERSION\n"
"POT-Creation-Date: 2019-11-19 15:46+0100\n"
"PO-Revision-Date: YEAR-MO-DA HO:MI+ZONE\n"
"Last-Translator: FULL NAME <EMAIL@ADDRESS>\n"
"Language-Team: LANGUAGE <LL@li.org>\n"
"MIME-Version: 1.0\n"
"Content-Type: text/plain; charset=UTF-8\n"
"Content-Transfer-Encoding: 8bit\n"
```
It's worth noting that it was working a month ago when I activated darwin support for libgda: https://github.com/NixOS/nixpkgs/pull/71200

It was also working fine last week, but I’m not sure exactly what changed in the mean time.

**Metadata**
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.0.0, macOS 10.15.1`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.1`
 - channels(seb): `"nixpkgs-20.03pre202062.84d582f4c6d"`
 - nixpkgs: `/Users/seb/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
attribute: libgda, itstool
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73762
