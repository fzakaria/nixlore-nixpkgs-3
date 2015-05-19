From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix: khal 0.4.0 does not work with python 3
Date: Tue, 19 May 2015 16:45:28 +0000
Message-ID: <7872.c103586274@nixpkgs.nixlore.dev>
In-Reply-To: <7872@nixpkgs.nixlore.dev>
References: <7872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7872#issuecomment-103586274
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the (travis) problem is due to:

```
tmp/nix-build-python2.7-khal-0.4.0.drv-0/easy_install-AAdIlo/lxml-3.4.4/src/lxml/includes/etree_defs.h:14:31: fatal error: libxml/xmlversion.h: No such file or directory
 #include "libxml/xmlversion.h"
```

But I don't think libxml is a dependency of khal itself - so something is broken somewhere...
