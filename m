From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python36Packages.rlp fails to build
Date: Tue, 28 Aug 2018 03:35:23 +0000
Message-ID: <44224.c416440217@nixpkgs.nixlore.dev>
In-Reply-To: <44224@nixpkgs.nixlore.dev>
References: <44224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44224#issuecomment-416440217
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if `pypandoc` actually does not work with `pandoc>=2`.

From what I can tell, it looks to me like the Arch `python-pypandoc` package uses `pandoc>=2` however I have not tested that this package actually works: https://git.archlinux.org/svntogit/community.git/tree/trunk/PKGBUILD?h=packages/python-pypandoc

Also looking at the code for `pypandoc` it appears to be downloading `pandoc>=2`, so I'm guessing it might actually work with `pandoc>=2` to some degree:

https://github.com/bebraw/pypandoc/blob/master/pypandoc/pandoc_download.py#L24-L41

This is the error I get after adding `doCheck = false;` and letting it build `pypandoc`, when other libraries attempt to actually use `pypandoc`.

```
Traceback (most recent call last):
  File "/nix/store/ylybfm2wdy4npsiryzpn1vbpv3fagyix-python3.6-setuptools-markdown-0.2/lib/python3.6/site-packages/setuptools_markdown.py", line 22, in long_description_markdown_filename
    output = pypandoc.convert(markdown_filename, 'rst')
  File "/nix/store/yzm46clpxbdyc7drcmyn9grmg2wiqpzd-python3.6-pypandoc-1.4/lib/python3.6/site-packages/pypandoc/__init__.py", line 69, in convert
    outputfile=outputfile, filters=filters)
  File "/nix/store/yzm46clpxbdyc7drcmyn9grmg2wiqpzd-python3.6-pypandoc-1.4/lib/python3.6/site-packages/pypandoc/__init__.py", line 260, in _convert_input
    _ensure_pandoc_path()
  File "/nix/store/yzm46clpxbdyc7drcmyn9grmg2wiqpzd-python3.6-pypandoc-1.4/lib/python3.6/site-packages/pypandoc/__init__.py", line 544, in _ensure_pandoc_path
    raise OSError("No pandoc was found: either install pandoc and add it\n"
OSError: No pandoc was found: either install pandoc and add it
to your PATH or or call pypandoc.download_pandoc(...) or
install pypandoc wheels with included pandoc.
```
