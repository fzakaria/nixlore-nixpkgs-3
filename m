From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: mirroring is bad
Date: Fri, 08 Apr 2016 11:41:34 +0000
Message-ID: <10026.c207395665@nixpkgs.nixlore.dev>
In-Reply-To: <10026@nixpkgs.nixlore.dev>
References: <10026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10026#issuecomment-207395665
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I tried mirroring to the tarball cache, but `copy-tarballs.pl` can't find any files to mirror:

```
$ DRY_RUN=1 ./maintainers/scripts/copy-tarballs.pl --expr 'with import ./. {}; lib.filter (p: p.tlType == "run") texlive.scheme-full.pkgs'
evaluation returned 0 tarballs
mirrored 0 files, already have 0 files
```

Uploading to the binary cache won't work very well, because the tarballs will probably get garbage-collected (not being referenced by a release).
