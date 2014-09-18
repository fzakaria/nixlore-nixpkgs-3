From: "kevinburke" <kevinburke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't install Twisted
Date: Thu, 18 Sep 2014 05:23:43 +0000
Message-ID: <4135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4135
X-GitHub-Login: kevinburke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I run

nix-env -i python

then

pip install twisted

I get the following traceback:

```
Exception:
Traceback (most recent call last):
  File "/home/kevin/code/hamms/venv/lib/python2.7/site-packages/pip/basecommand.py", line 122, in main
    status = self.run(options, args)
  File "/home/kevin/code/hamms/venv/lib/python2.7/site-packages/pip/commands/install.py", line 278, in run
    requirement_set.prepare_files(finder, force_root_egg_info=self.bundle, bundle=self.bundle)
  File "/home/kevin/code/hamms/venv/lib/python2.7/site-packages/pip/req.py", line 1197, in prepare_files
    do_download,
  File "/home/kevin/code/hamms/venv/lib/python2.7/site-packages/pip/req.py", line 1375, in unpack_url
    self.session,
  File "/home/kevin/code/hamms/venv/lib/python2.7/site-packages/pip/download.py", line 582, in unpack_http_url
    unpack_file(temp_location, location, content_type, link)
  File "/home/kevin/code/hamms/venv/lib/python2.7/site-packages/pip/util.py", line 625, in unpack_file
    untar_file(filename, location)
  File "/home/kevin/code/hamms/venv/lib/python2.7/site-packages/pip/util.py", line 543, in untar_file
    tar = tarfile.open(filename, mode)
  File "/usr/local/lib/python2.7/tarfile.py", line 1678, in open
    return func(name, filemode, fileobj, **kwargs)
  File "/usr/local/lib/python2.7/tarfile.py", line 1744, in bz2open
    raise CompressionError("bz2 module is not available")
CompressionError: bz2 module is not available
```

Is it possible to install python with the bz2 module compiled in?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4135
