From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytorch: 0.4.1 -> 1.0.0
Date: Mon, 24 Dec 2018 09:17:09 +0000
Message-ID: <52437.c449707546@nixpkgs.nixlore.dev>
In-Reply-To: <52437@nixpkgs.nixlore.dev>
References: <52437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52437#issuecomment-449707546
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One small issue:
```
$ /nix/store/7rpmkhnqiqgbnhc1n9bp5xyh5x879n53-python3.7-pytorch-1.0.0/bin/convert-onnx-to-caffe2 
Traceback (most recent call last):
  File "/nix/store/7rpmkhnqiqgbnhc1n9bp5xyh5x879n53-python3.7-pytorch-1.0.0/bin/.convert-onnx-to-caffe2-wrapped", line 8, in <module>
    from caffe2.python.onnx.bin.conversion import onnx_to_caffe2
  File "/nix/store/7rpmkhnqiqgbnhc1n9bp5xyh5x879n53-python3.7-pytorch-1.0.0/lib/python3.7/site-packages/caffe2/python/__init__.py", line 2, in <module>
    from caffe2.proto import caffe2_pb2
  File "/nix/store/7rpmkhnqiqgbnhc1n9bp5xyh5x879n53-python3.7-pytorch-1.0.0/lib/python3.7/site-packages/caffe2/proto/caffe2_pb2.py", line 6, in <module>
    from google.protobuf.internal import enum_type_wrapper
ModuleNotFoundError: No module named 'google'
```
