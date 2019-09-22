From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Sun, 22 Sep 2019 23:57:14 +0000
Message-ID: <65041.c533930211@nixpkgs.nixlore.dev>
In-Reply-To: <65041@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#issuecomment-533930211
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rebased the commit over master, double-checked that openmpi is still correct, and added extra python dependencies for tensorboard (which requires a fairly recent nixpkgs -- https://github.com/NixOS/nixpkgs/commit/377a60f902ca4a941208b086a81353479b7c6116 at least). On my laptop:

```
>>> import torch.utils.tensorboard
WARNING:root:This caffe2 python run does not have GPU support. Will run in CPU only mode.
>>>
```

The new diff can be viewed here https://github.com/stites/pytorch-world/commit/0e59fe263f21582e98084748e42f51f8fa67bfdb

Ready for another round of review.
