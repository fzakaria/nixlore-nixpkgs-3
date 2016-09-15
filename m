From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fuse: 2.9.5 -> 2.9.7
Date: Thu, 15 Sep 2016 00:39:19 +0000
Message-ID: <18598.c247199892@nixpkgs.nixlore.dev>
In-Reply-To: <18598@nixpkgs.nixlore.dev>
References: <18598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18598#issuecomment-247199892
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fuse` builds fine but when trying to build the packages that depend on it I'm getting the following error:-

``` text
building path(s) ‘/nix/store/zx6j96pcwfpwl4v7s3p9i6fagrp47nz0-fetchdarcs’
getting http://common-lisp.net/project/trivial-utf-8/darcs/trivial-utf-8/   into /nix/store/zx6j96pcwfpwl4v7s3p9i6fagrp47nz0-fetchdarcs

darcs failed:  Not a repository: http://common-lisp.net/project/trivial-utf-8/darcs/trivial-utf-8 (Problem with the SSL CA cert (path? access rights?))

HINT: Do you have the right URI for the repository?

builder for ‘/nix/store/958qnvv0a9v8jbpyzdvph73y3pcvbsvj-fetchdarcs.drv’ failed with exit code 2
building path(s) ‘/nix/store/w604nmzv276crc5mm3qcx7h4g2ngijxn-fetchdarcs’ 
cannot build derivation ‘/nix/store/42xxa1mx608icjg6i18nz7kp0iypmsf7-lisp-trivial-utf-8-2011-09-08.drv’: 1 dependencies couldn't be built
```

I tried to fix this in https://github.com/NixOS/nixpkgs/pull/18598/commits/db5c2a0df1c77dc52976de4f0adebbb97bc769f9 but the issue persists...
