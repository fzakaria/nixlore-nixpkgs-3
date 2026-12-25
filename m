From: "binli" <binli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python314: fix documentation build after update to 3.14.11
Date: Fri, 25 Dec 2026 14:12:31 +0000
Message-ID: <607232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607232
X-GitHub-Login: binli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225141231.yZX1GG3p6GTpkb0QCM3-CeK8QLq79volNgvAquW46_Q@z>

python3.14-3.14.11-doc build failed from unstable.
```
    (unstable.python3.withPackages (ps: with ps; [
      flake8
      jinja2
      launchpadlib
      llm-openrouter
      pyyaml
      requests
    ]))
```
```
Versions
========

* Platform:         linux; (Linux-7.3.10-x86_64-with-glibc2.44)
* Python version:   3.14.11 (CPython)
* Sphinx version:   9.2.0
* Docutils version: 0.23.1
* Jinja2 version:   3.1.6
* Pygments version: 2.21.0

Last Messages
=============


    looking for now-outdated files...
    none found
    pickling environment...
    done
    checking consistency...
    /build/Python-3.14.11/Doc/howto/argparse.rst: document is referenced in multiple toctrees: ['howto/index', 'library/argparse'], selecting: library/argparse <- howto/argparse
    done
    preparing documents...
    failed

Loaded Extensions
=================

* sphinx.ext.mathjax (9.2.0)
* alabaster (1.0.0)
* sphinxcontrib.applehelp (2.0.0)
* sphinxcontrib.devhelp (2.0.0)
* sphinxcontrib.htmlhelp (2.1.0)
* sphinxcontrib.serializinghtml (2.0.0)
* sphinxcontrib.qthelp (2.0.0)
* audit_events (2.0)
* availability (1.0)
* c_annotations (1.0)
* changes (1.0)
* glossary_search (1.0)
* grammar_snippet (1.0)
* implementation_detail (1.0)
* issue_role (1.0)
* lexers (1.0)
* misc_news (1.0)
* pydoc_topics (1.0)
* pyspecific (1.0)
* sphinx.ext.coverage (9.2.0)
* sphinx.ext.doctest (9.2.0)
* sphinx.ext.extlinks (9.2.0)
* python_docs_theme (2026.4)

Traceback
=========

    Traceback (most recent call last):
      File "/nix/store/7ngv2yaqi9pkjzwlgvr3kbam7wpmd8lk-python3.14-sphinx-9.2.0/lib/python3.14/site-packages/sphinx/cmd/build.py", line 432, in build_main
        app.build(args.force_all, args.filenames)
        ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
      File "/nix/store/7ngv2yaqi9pkjzwlgvr3kbam7wpmd8lk-python3.14-sphinx-9.2.0/lib/python3.14/site-packages/sphinx/application.py", line 442, in build
        self.builder.build_update()
        ~~~~~~~~~~~~~~~~~~~~~~~~~^^
      File "/nix/store/7ngv2yaqi9pkjzwlgvr3kbam7wpmd8lk-python3.14-sphinx-9.2.0/lib/python3.14/site-packages/sphinx/builders/__init__.py", line 381, in build_update
        self.build(
        ~~~~~~~~~~^
            to_build,
            ^^^^^^^^^
        ...<2 lines>...
            method='update',
            ^^^^^^^^^^^^^^^^
        )
        ^
      File "/nix/store/7ngv2yaqi9pkjzwlgvr3kbam7wpmd8lk-python3.14-sphinx-9.2.0/lib/python3.14/site-packages/sphinx/builders/__init__.py", line 460, in build
        self.write(docnames, updated_docnames, method)
        ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
      File "/nix/store/7ngv2yaqi9pkjzwlgvr3kbam7wpmd8lk-python3.14-sphinx-9.2.0/lib/python3.14/site-packages/sphinx/builders/__init__.py", line 742, in write
        self.prepare_writing(docnames)
        ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^
      File "/nix/store/7ngv2yaqi9pkjzwlgvr3kbam7wpmd8lk-python3.14-sphinx-9.2.0/lib/python3.14/site-packages/sphinx/builders/html/__init__.py", line 434, in prepare_writing
        self.indexer = IndexBuilder(
                       ~~~~~~~~~~~~^
            self.env,
            ^^^^^^^^^
        ...<2 lines>...
            self.config.html_search_scorer,
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        )
        ^
      File "/nix/store/7ngv2yaqi9pkjzwlgvr3kbam7wpmd8lk-python3.14-sphinx-9.2.0/lib/python3.14/site-packages/sphinx/search/__init__.py", line 315, in __init__
        with open(scoring, 'rb') as fp:
             ~~~~^^^^^^^^^^^^^^^
    FileNotFoundError: [Errno 2] No such file or directory: 'tools/static/search_scorer.js'


The full traceback has been saved in:
/build/sphinx-err-86g3elei.log

To report this error to the developers, please open an issue at <https://github.com/sphinx-doc/sphinx/issues/>. Thanks!
Please also report this if it was a user error, so that a better error message can be provided next time.
error: Cannot build '/nix/store/rqrcdj8jlrxgdingww4zagadp7rq6phs-python3.14-3.14.11-doc.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/ldrw7n4r0l0rpai63fps787vznar44yx-python3.14-3.14.11-doc
error: Cannot build '/nix/store/m4rpfcbir0hcbfa1xh17yxx0vcpj0b7l-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/839km6hvdhxd449xm6mcm1hy29pm0yfk-system-path
```
## Things done

- [ x ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ x ] Follows the [automation/AI policy].
- Built on platform:
  - [ x ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/607232
base-commit: de31a3e615f43ac2c018b16c15187dd2306f27bc
