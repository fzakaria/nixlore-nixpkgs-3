From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Fri, 20 Sep 2019 13:53:16 +0000
Message-ID: <65041.c533563020@nixpkgs.nixlore.dev>
In-Reply-To: <65041@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#issuecomment-533563020
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think probably out of scope for this PR but when I tested the tensorboard integration I get this:
```
nix-shell -p '(python3.withPackages (ps: [ps.pytorch ps.tensorflow-tensorboard]))'
python3
>>> import torch.utils.tensorboard
...
    from .writer import FileWriter, SummaryWriter  # noqa F401
  File "/nix/store/2yzgdpfa54ckx9x662l8rq1x50d6ibgd-python3-3.7.4-env/lib/python3.7/site-packages/torch/utils/tensorboard/writer.py", line 18, in <module>
    from ._convert_np import make_np
  File "/nix/store/2yzgdpfa54ckx9x662l8rq1x50d6ibgd-python3-3.7.4-env/lib/python3.7/site-packages/torch/utils/tensorboard/_convert_np.py", line 12, in <module>
    from caffe2.python import workspace
  File "/nix/store/2yzgdpfa54ckx9x662l8rq1x50d6ibgd-python3-3.7.4-env/lib/python3.7/site-packages/caffe2/python/workspace.py", line 15, in <module>
    from past.builtins import basestring
ModuleNotFoundError: No module named 'past'
```
I suspect it's this dependency https://pypi.org/project/past/ which hasn't been packaged for nixpkgs yet AFAICT.
