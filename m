From: "jdanbrown" <jdanbrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: s3cmd: module python-magic is not available
Date: Mon, 18 Jun 2018 22:22:24 +0000
Message-ID: <13612.c398214233@nixpkgs.nixlore.dev>
In-Reply-To: <13612@nixpkgs.nixlore.dev>
References: <13612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13612#issuecomment-398214233
X-GitHub-Login: jdanbrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a solution that worked for me:
1. Observe in the code that `import magic` is what's triggering the "Module python-magic is not available" error msg:
   - https://github.com/s3tools/s3cmd/blob/b549182/S3/S3.py#L51
   - https://github.com/s3tools/s3cmd/blob/b549182/S3/S3.py#L95
2. Repro the failing import to get more information:
```sh
$ python -c 'import magic'
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/Users/danb/miniconda3/lib/python3.6/site-packages/magic.py", line 181, in <module>
    raise ImportError('failed to find libmagic.  Check your installation')
ImportError: failed to find libmagic.  Check your installation
```
3. Since I'm using conda, I can reinstall the `python-magic` package to get the native `libmagic` dependency. If you aren't using conda, then something like `brew install libmagic` (osx) or `apt-get install libmagic-dev` (ubuntu) might work.
```sh
$ conda install -y python-magic
...
The following NEW packages will be INSTALLED:

    libmagic:     5.32-0                                conda-forge
    libopenblas:  0.2.20-hdc02c5d_7
    numpy-base:   1.14.3-py36h7ef55bc_1
    python-magic: 0.4.15-py36_0                         conda-forge
...
```
4. Re-run the import to verify that it no longer fails:
```sh
$ python -c 'import magic'
```
