From: "CactiChameleon9" <CactiChameleon9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfposter: 0.8.1 -> 0.9.1
Date: Thu, 24 Dec 2026 09:36:00 +0000
Message-ID: <504658.c8028375095@nixpkgs.nixlore.dev>
In-Reply-To: <504658@nixpkgs.nixlore.dev>
References: <504658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504658#issuecomment-8028375095
X-GitHub-Login: CactiChameleon9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224093600.IVezTBhFZTbJPF3F5zejUzGKwJ8vRCfLHpxxV5i-V_c@z>

Hey, I can make a new issue for this... but just wanted to first check if this was working at the time of packaging?

~Seems like the current version of pypdf doesn't support the methods that pdfposter is trying to use:~
```
pypdf.errors.DeprecationError: Calling `PageObject.replace_contents()` for pages not assigned to a writer is deprecated and has been removed in pypdf 7.0.0. Attach the page to the writer first or use `PdfWriter(clone_from=...)` directly. The existing approach has proved being unreliable.
```
Edit, attaching full error. Might not be pdfposter related:
```
Traceback (most recent call last):
  File "/nix/store/x7sn57i6g5f5j6pbs4wj24fkz5gyp8ai-pdfposter-0.9.1/bin/.pdfposter-wrapped", line 9, in <module>
    sys.exit(run())
             ~~~^^
  File "/nix/store/x7sn57i6g5f5j6pbs4wj24fkz5gyp8ai-pdfposter-0.9.1/lib/python3.14/site-packages/pdfposter/cmd.py", line 206, in run
    main(args, infilename=args.infilename, outfilename=args.outfilename)
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/x7sn57i6g5f5j6pbs4wj24fkz5gyp8ai-pdfposter-0.9.1/lib/python3.14/site-packages/pdfposter/__init__.py", line 332, in main
    posterize(outpdf, page, opts.media_size, opts.poster_size, opts.scale,
    ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
              opts.use_ArtBox)
              ^^^^^^^^^^^^^^^^
  File "/nix/store/x7sn57i6g5f5j6pbs4wj24fkz5gyp8ai-pdfposter-0.9.1/lib/python3.14/site-packages/pdfposter/__init__.py", line 264, in posterize
    page.scale_by(scale)
    ~~~~~~~~~~~~~^^^^^^^
  File "/nix/store/6j1p09lif6pgpbll8a29g85hmcd5kd6x-python3.14-pypdf-7.3.1/lib/python3.14/site-packages/pypdf/_page.py", line 1797, in scale_by
    self.scale(factor, factor)
    ~~~~~~~~~~^^^^^^^^^^^^^^^^
  File "/nix/store/6j1p09lif6pgpbll8a29g85hmcd5kd6x-python3.14-pypdf-7.3.1/lib/python3.14/site-packages/pypdf/_page.py", line 1749, in scale
    self.add_transformation((sx, 0, 0, sy, 0, 0))
    ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/6j1p09lif6pgpbll8a29g85hmcd5kd6x-python3.14-pypdf-7.3.1/lib/python3.14/site-packages/pypdf/_page.py", line 1709, in add_transformation
    self.replace_contents(content)
    ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File "/nix/store/6j1p09lif6pgpbll8a29g85hmcd5kd6x-python3.14-pypdf-7.3.1/lib/python3.14/site-packages/pypdf/_page.py", line 1215, in replace_contents
    deprecation(
    ~~~~~~~~~~~^
        "Calling `PageObject.replace_contents()` for pages not assigned to a writer is deprecated "
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        "and has been removed in pypdf 7.0.0. Attach the page to the writer first or use "
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        "`PdfWriter(clone_from=...)` directly. The existing approach has proved being unreliable."
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/6j1p09lif6pgpbll8a29g85hmcd5kd6x-python3.14-pypdf-7.3.1/lib/python3.14/site-packages/pypdf/_utils.py", line 482, in deprecation
    raise DeprecationError(msg)
pypdf.errors.DeprecationError: Calling `PageObject.replace_contents()` for pages not assigned to a writer is deprecated and has been removed in pypdf 7.0.0. Attach the page to the writer first or use `PdfWriter(clone_from=...)` directly. The existing approach has proved being unreliable.
```
