From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytorch: 0.4.1 -> 1.0.0
Date: Mon, 24 Dec 2018 10:47:05 +0000
Message-ID: <52437.c449718038@nixpkgs.nixlore.dev>
In-Reply-To: <52437@nixpkgs.nixlore.dev>
References: <52437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52437#issuecomment-449718038
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another, slightly subtle issue is this:

```
$ NIX_PATH=nixpkgs=$pwd nix-shell -p python3Packages.pytorch
$ python
Python 3.7.1 (default, Oct 20 2018, 06:25:16) 
[GCC 7.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import torch
>>> torch.__version__
'1.0.0a0'
```

i.e. the version is `1.0.0a0` for some reason. As a consequence e.g. pyro-ppl doesn't pick this up as `>=1.0.0`

This seems to come from here: https://github.com/pytorch/pytorch/blob/v1.0.0/setup.py#L267 - so I suspect we need to override `PYTORCH_BUILD_VERSION` here?
