From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.onnx: init at version 1.6.0
Date: Wed, 16 Oct 2019 16:54:57 +0000
Message-ID: <71211.c542794867@nixpkgs.nixlore.dev>
In-Reply-To: <71211@nixpkgs.nixlore.dev>
References: <71211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71211#issuecomment-542794867
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python2 version seems to be broken
```
[nix-shell:/home/jon/.cache/nix-review/pr-71211-1]$ nix-shell --pure -p "with import ./nixpkgs {}; pythonPackages.onnx"

[nix-shell:/home/jon/.cache/nix-review/pr-71211-1]$ python
Python 2.7.16 (default, Mar  2 2019, 18:34:01)
[GCC 8.3.0] on linux2
Type "help", "copyright", "credits" or "license" for more information.
>>> import onnx
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/p5257ap9szl0x8zsn5g920b4nrcnviq2-python2.7-onnx-1.6.0/lib/python2.7/site-packages/onnx/__init__.py", line 9, in <module>
    from onnx.external_data_helper import load_external_data_for_model, write_external_data_tensors
  File "/nix/store/p5257ap9szl0x8zsn5g920b4nrcnviq2-python2.7-onnx-1.6.0/lib/python2.7/site-packages/onnx/external_data_helper.py", line 10, in <module>
    from .onnx_pb import TensorProto, ModelProto
  File "/nix/store/p5257ap9szl0x8zsn5g920b4nrcnviq2-python2.7-onnx-1.6.0/lib/python2.7/site-packages/onnx/onnx_pb.py", line 8, in <module>
    from .onnx_ml_pb2 import *  # noqa
  File "/nix/store/p5257ap9szl0x8zsn5g920b4nrcnviq2-python2.7-onnx-1.6.0/lib/python2.7/site-packages/onnx/onnx_ml_pb2.py", line 7, in <module>
    from google.protobuf.internal import enum_type_wrapper
ImportError: No module named google.protobuf.internal
```
