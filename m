From: "jackkamm" <jackkamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.12-3.12.13-doc
Date: Fri, 01 Jan 2027 03:31:34 +0000
Message-ID: <499166.c8272148370@nixpkgs.nixlore.dev>
In-Reply-To: <499166@nixpkgs.nixlore.dev>
References: <499166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499166#issuecomment-8272148370
X-GitHub-Login: jackkamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am running into the similar issue -- however, on system upgrade to nixos-26.11, and for Python 3.14.

For now, I am successfully using the workaround `documentation.doc.enable = false;`.

The immediate culprit is:
```
error: Cannot build '/nix/store/75kcqwi5cfdxbil8ryl5j35illz71k14-python3.14-3.14.11-doc.drv'.
Reason: builder failed with exit code 2.
Output paths:
/nix/store/mjz60kdh06i6m9vkk8lldi2nqnnacvy0-python3.14-3.14.11-doc
```
And the tail of the log is:
```
Traceback
=========

    Traceback (most recent call last):
      File "/nix/store/psswpibz56cczwdyag8d0azw7718z584-python3.14-sphinx-9.1.0/lib/python3.14/site-packages/sphinx/cmd/build.py", line 432, in build_main
        app.build(args.force_all, args.filenames)
        ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
      File "/nix/store/psswpibz56cczwdyag8d0azw7718z584-python3.14-sphinx-9.1.0/lib/python3.14/site-packages/sphinx/application.py", line 442, in build
        self.builder.build_update()
        ~~~~~~~~~~~~~~~~~~~~~~~~~^^
      File "/nix/store/psswpibz56cczwdyag8d0azw7718z584-python3.14-sphinx-9.1.0/lib/python3.14/site-packages/sphinx/builders/__init__.py", line 381, in build_update
        self.build(
        ~~~~~~~~~~^
            to_build,
            ^^^^^^^^^
        ...<2 lines>...
            method='update',
            ^^^^^^^^^^^^^^^^
        )
        ^
      File "/nix/store/psswpibz56cczwdyag8d0azw7718z584-python3.14-sphinx-9.1.0/lib/python3.14/site-packages/sphinx/builders/__init__.py", line 460, in build
        self.write(docnames, updated_docnames, method)
        ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
      File "/nix/store/psswpibz56cczwdyag8d0azw7718z584-python3.14-sphinx-9.1.0/lib/python3.14/site-packages/sphinx/builders/__init__.py", line 742, in write
        self.prepare_writing(docnames)
        ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^
      File "/nix/store/psswpibz56cczwdyag8d0azw7718z584-python3.14-sphinx-9.1.0/lib/python3.14/site-packages/sphinx/builders/html/__init__.py", line 434, in prepare_writing
        self.indexer = IndexBuilder(
                       ~~~~~~~~~~~~^
            self.env,
            ^^^^^^^^^
        ...<2 lines>...
            self.config.html_search_scorer,
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        )
        ^
      File "/nix/store/psswpibz56cczwdyag8d0azw7718z584-python3.14-sphinx-9.1.0/lib/python3.14/site-packages/sphinx/search/__init__.py", line 313, in __init__
        with open(scoring, 'rb') as fp:
             ~~~~^^^^^^^^^^^^^^^
    FileNotFoundError: [Errno 2] No such file or directory: 'tools/static/search_scorer.js'


The full traceback has been saved in:
/build/sphinx-err-m45b1df1.log

To report this error to the developers, please open an issue at <https://github.com/sphinx-doc/sphinx/issues/>. Thanks!
Please also report this if it was a user error, so that a better error message can be provided next time.
```
