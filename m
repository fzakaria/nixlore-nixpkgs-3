From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build pytorch
Date: Wed, 26 Sep 2018 14:55:56 +0000
Message-ID: <46032.c424747128@nixpkgs.nixlore.dev>
In-Reply-To: <46032@nixpkgs.nixlore.dev>
References: <46032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46032#issuecomment-424747128
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


@akamaus It works!

```
LD_PRELOAD=/lib64/libcuda.so.1:/lib64/libnvidia-fatbinaryloader.so.390.67 python
Python 3.6.6 (default, Jun 27 2018, 05:47:41) 
[GCC 7.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import torch
>>> 
```

I am quite aware of the version mismatch problem --- I've been maintainer of the TF package for many months. I don't think that there is any way around it though, since the driver is loaded in the kernel. (But perhaps you'll surprise me again...)

To wrap up: I am ready to close this issue. It would be nice to document all this somewhere in nixpkgs manual though.
