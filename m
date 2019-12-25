From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/16] Another batch of Python 2 clean-ups
Date: Wed, 25 Dec 2019 07:16:08 +0000
Message-ID: <76488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76488
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Continued from https://github.com/NixOS/nixpkgs/pull/75668

I was digging through my system’s build-time closure using `nix-store -q --graph $(nix-instantiate -I nixos-config=/etc/nixos/configuration.nix -I nixpkgs=$PWD '<nixpkgs/nixos>' -A system) | dijkstra -da $(nix-instantiate '<nixpkgs>' -A python2) | gvpr -c 'N[dist>1000.0]{delete(NULL, $)}' | xdot -` and eliminating Python 2 from derivations referencing it by replacing it with Python 3 whenever possible.

#### Testing

- [x] Built individual packages based against unstable:
    - [x] `libplist`
    - [x] `gst_all_1.gst-validate`
    - [x] `gst_all_1.gst-editing-services`
    - [x] `strongswan`
    - [x] `libnl`
    - [x] `gst_all_1.gst-plugins-ugly`
    - [x] `gn`
        - [x] test if `v8` builds with this as well
    - [x] `htop`
    - [x] `mda_lv2`
    - [x] `folks`
    - [x] `qt5.qtdeclarative`
    - [x] `gnumeric`
    - [x] `packagekit`
    - [x] `libpwquality`
    - [x] `crda` (https://lore.kernel.org/linux-wireless/24df021f5e30c51e2d9fff8533ff5591d37d2d2d.camel@gmail.com/)

Some packages were not handled in https://github.com/NixOS/nixpkgs/pull/75668:
* `asciidoc` (`asciidoctor` in Ruby is the new upstream, switch to https://github.com/asciidoc/asciidoc-py3/releases)
* `llvm_*` (not sure about bootstrapping)
* `ninja` (Darwin bootstrapping issue https://github.com/NixOS/nixpkgs/pull/75668#issuecomment-565812451, https://gist.github.com/GrahamcOfBorg/130aa188dad522a3e0df7ce27006565e)
* `parted` (two tests are failing)
* `spidermonkey_60` (takes too long to build)
* `qtbase` (takes too long to build)
* `telepathy-glib` (`telepathy-logger` depends on Python 2)

New findings not covered here or in the previous PR:
- ~~`crda`~~ now patched

    <del>error</del>```
      GEN  keys-gcrypt.c
      Trusted pubkeys: pubkeys/sforshee.key.pub.pem pubkeys/linville.key.pub.pem
      File "./utils/key2pub.py", line 6
        except ImportError, e:
                          ^
    SyntaxError: invalid syntax
    make: *** [Makefile:115: keys-gcrypt.c] Error 1
    ```
- `lilypond`: `ERROR: Please install required programs:  python3 < 3.0 (installed: 3.7.5) python3 < 3.0 (installed: 3.7.5) python3 < 3.0 (installed: 3.7.5) Python.h (python-devel, python-dev or libpython-dev package)`
- `dblatex`:
    ```
      File "./setup.py", line 86
        print self._package_base
                 ^
    SyntaxError: Missing parentheses in call to 'print'. Did you mean print(self._package_base)?
    ``` https://sourceforge.net/p/dblatex/mailman/dblatex-devel/thread/CAA19uiQVNJezugn6t9BsL3rY481DOG65B2buw2hs2KmK6Z9wBg%40mail.gmail.com/#msg36759114
- `zziplib` (handled in https://github.com/NixOS/nixpkgs/pull/85147) https://github.com/gdraheim/zziplib/issues/47:
    ```
    make[3]: Entering directory '/build/zziplib-0.13.69/x86_64-pc-linux-gnu/docs'
    PYTHONDONTWRITEBYTECODE=1  /nix/store/5dbidajmgrvskv7kj6bwrkza8szxkgar-python3-3.7.5/bin/python  ../../docs/makedocs.py ../../zzip/*.c  \
                       "--package=zziplib" "--version=0.13.69" \
                       "--onlymainheader=zzip/lib.h" "--output=zziplib"
      File "../../docs/makedocs.py", line 40
        print t_fileheader.get_filename(), t_fileheader.src_mainheader()
                         ^
    SyntaxError: invalid syntax
    make[3]: *** [Makefile:584: zziplib.xml] Error 1
    ```
- `mercurial` (handled in https://github.com/NixOS/nixpkgs/pull/76126)
* `duplicity` (does no support Python 3 in stable version)
* `backblaze-b2` ([should be](https://github.com/Backblaze/B2_Command_Line_Tool#140-april-25-2019) supported but cannot test it)
* `scons` (handled in https://github.com/NixOS/nixpkgs/pull/75877)
* `subversion` (via `checkInputs`, even when tests are disabled)
* `inkscape` (fixed in upcoming release https://github.com/NixOS/nixpkgs/pull/50286)
* `gimp` (fixed in upcoming release https://github.com/NixOS/nixpkgs/pull/67576)
* `mypaint` (fixed in upcoming release https://github.com/NixOS/nixpkgs/pull/54677)
* `wafHook` (???)
* `gitAndTools.git-bz` (???)
* `nodejs` (too big, ??? firefox depends on this)
* `firefox` (too big)
* `chromium` (too big)
* `v8`
    ```
    ERROR at //build/config/linux/pkg_config.gni:103:17: Script returned non-zero exit code.
        pkgresult = exec_script(pkg_config_script, args, "value")
                    ^----------
    Current dir: /build/source/out/Release/
    Command: python /build/source/build/config/linux/pkg-config.py glib-2.0 gmodule-2.0 gobject-2.0 gthread-2.0
    Returned 1.
    stderr:

      File "/build/source/build/config/linux/pkg-config.py", line 57
        print "You must specify an architecture via -a if using a sysroot."
                                                                          ^
    SyntaxError: Missing parentheses in call to 'print'. Did you mean print("You must specify an architecture via -a if using a sysroot.")?

    See //build/config/linux/BUILD.gn:89:3: whence it was called.
      pkg_config("glib") {
      ^-------------------
    See //build/config/compiler/BUILD.gn:228:18: which caused the file to be included.
        configs += [ "//build/config/linux:compiler" ]
                     ^------------------------------
    ```
* `tdesktop` (`error: gyp-2015-06-11 not supported for interpreter python3.7`)
* `neard` (GUI tools depend on PyGTK)
* `gitAndTools.git-hub` (:disappointed: https://github.com/sociomantic-tsunami/git-hub/issues/224)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76488
base-commit: 5aed91512da5e972289fbd0ecd3cf74efa7d81fe
