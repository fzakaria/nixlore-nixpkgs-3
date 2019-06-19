From: "avitex" <avitex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.caffe: fix caffe python bindings
Date: Wed, 19 Jun 2019 13:05:29 +0000
Message-ID: <63324.rc295285325@nixpkgs.nixlore.dev>
In-Reply-To: <63324.rc295271389@nixpkgs.nixlore.dev>
References: <63324@nixpkgs.nixlore.dev> <63324.rc295271389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63324#discussion_r295285325
X-GitHub-Login: avitex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/caffe/default.nix b/pkgs/applications/science/math/caffe/default.nix
> @@ -73,9 +73,17 @@ stdenv.mkDerivation rec {
> [...]
>                  ;
>  
> -  propagatedBuildInputs = lib.optional pythonSupport python.pkgs.protobuf;
> -
> -  outputs = [ "bin" "out"];
> +  propagatedBuildInputs = lib.optionals pythonSupport (
> +    # requirements.txt
> +    let pp = python.pkgs; in ([

The build works regardless of the clash, simply start up python and `import caffe`.
```
Python 3.7.3 (default, Mar 25 2019, 20:59:09)
[GCC 7.4.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import caffe
Failed to include caffe_pb2, things might go wrong!
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/30n7msvdrqhj4ab9151rp402j50vdsck-caffe-1.0/lib/python3.7/site-packages/caffe/__init__.py", line 4, in <module>
    from .proto.caffe_pb2 import TRAIN, TEST
  File "/nix/store/30n7msvdrqhj4ab9151rp402j50vdsck-caffe-1.0/lib/python3.7/site-packages/caffe/proto/caffe_pb2.py", line 7, in <module>
    from google.protobuf.internal import enum_type_wrapper
ModuleNotFoundError: No module named 'google'
```
