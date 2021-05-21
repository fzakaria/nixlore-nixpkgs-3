From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change default date of nix store to increase compatibility?
Date: Fri, 21 May 2021 19:55:07 +0000
Message-ID: <60446.c846219468@nixpkgs.nixlore.dev>
In-Reply-To: <60446@nixpkgs.nixlore.dev>
References: <60446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60446#issuecomment-846219468
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a note that you can't build epub documents using sphinx due to this. Further, it seems to be choking on pulling a `mimetypes` file from the store (as predicted would happen)... :grin:
```
$ make epub
...
Traceback (most recent call last):
  File "/nix/store/aar6diwl9bw72bckp21zpiclmcpyg9hr-python3.8-sphinx-3.0.3/lib/python3.8/site-packages/sphinx/cmd/build.py", line 280, in build_main
    app.build(args.force_all, filenames)
  File "/nix/store/aar6diwl9bw72bckp21zpiclmcpyg9hr-python3.8-sphinx-3.0.3/lib/python3.8/site-packages/sphinx/application.py", line 348, in build
    self.builder.build_update()
  File "/nix/store/aar6diwl9bw72bckp21zpiclmcpyg9hr-python3.8-sphinx-3.0.3/lib/python3.8/site-packages/sphinx/builders/__init__.py", line 297, in build_update
    self.build(to_build,
  File "/nix/store/aar6diwl9bw72bckp21zpiclmcpyg9hr-python3.8-sphinx-3.0.3/lib/python3.8/site-packages/sphinx/builders/__init__.py", line 364, in build
    self.finish()
  File "/nix/store/aar6diwl9bw72bckp21zpiclmcpyg9hr-python3.8-sphinx-3.0.3/lib/python3.8/site-packages/sphinx/builders/html/__init__.py", line 623, in finish
    self.handle_finish()
  File "/nix/store/aar6diwl9bw72bckp21zpiclmcpyg9hr-python3.8-sphinx-3.0.3/lib/python3.8/site-packages/sphinx/builders/epub3.py", line 82, in handle_finish
    self.build_epub()
  File "/nix/store/aar6diwl9bw72bckp21zpiclmcpyg9hr-python3.8-sphinx-3.0.3/lib/python3.8/site-packages/sphinx/builders/_epub_base.py", line 730, in build_epub
    epub.write(path.join(outdir, 'mimetype'), 'mimetype', ZIP_STORED)
  File "/nix/store/z65l1jqvxa58zzwwa3bvglb6asj4y8cv-python3-3.8.5/lib/python3.8/zipfile.py", line 1741, in write
    zinfo = ZipInfo.from_file(filename, arcname,
  File "/nix/store/z65l1jqvxa58zzwwa3bvglb6asj4y8cv-python3-3.8.5/lib/python3.8/zipfile.py", line 539, in from_file
    zinfo = cls(arcname, date_time)
  File "/nix/store/z65l1jqvxa58zzwwa3bvglb6asj4y8cv-python3-3.8.5/lib/python3.8/zipfile.py", line 362, in __init__
    raise ValueError('ZIP does not support timestamps before 1980')
```
Was looking through the `zipfile.py` [source code](https://github.com/python/cpython/blob/main/Lib/zipfile.py) though, and happened to notice this
```
        if not strict_timestamps and date_time[0] < 1980:
            date_time = (1980, 1, 1, 0, 0, 0)
        elif not strict_timestamps and date_time[0] > 2107:
            date_time = (2107, 12, 31, 23, 59, 59)
```
Looks like the default is `strict_timestamps=True`
```
    def from_file(cls, filename, arcname=None, *, strict_timestamps=True):
```
Could be a reasonable thing to patch I think.
