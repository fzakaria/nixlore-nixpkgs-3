From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow: 0.10.0 -> 0.12.0rc0
Date: Mon, 05 Dec 2016 14:47:34 +0000
Message-ID: <20794.c264872270@nixpkgs.nixlore.dev>
In-Reply-To: <20794@nixpkgs.nixlore.dev>
References: <20794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20794#issuecomment-264872270
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tindzk For some reason it the .so file contains a script:

```
cat /nix/store/qprvcgvh7l0rw99ywnzcr5f9fkqrwsm9-python-2.7.12-env/lib/python2.7/site-packages/tensorflow/python/_pywrap_tensorflow.so
#! /nix/store/8r21d159vxacg598hy2v2cyn4dargp6f-bash-4.3-p46/bin/bash -e
export PATH=/nix/store/sajcffrl9jlqp9ywpf2bs6qvq4niy0w4-python-2.7.12/bin:/nix/store/bd2wijgnwxan0dq3ix32wj73sjm0m4zp-python2.7-tensorflow/bin:/nix/store/651fsmql7jjqgaxzldd500qzbj1b3a1v-python2.7-numpy-1.11.2/bin:/nix/store/wa63dlrhqx8kpkv8mazhgwx1mfhwgfxw-openblas-0.2.19/bin:/nix/store/f0l6g80v5nyc06iv975va4ps4mhlwwvs-python2.7-setuptools-28.8.0/bin:/nix/store/45fcvk3bdlby9yv709cd3gbdbnppvav9-protobuf-3.1.0/bin:/nix/store/3f5kc88shqgnh6i91kabm2wzgglfib4s-swig-3.0.10/bin:/nix/store/ma9rlqcr9az6znph5r0q68wf9ypwvdjw-python2.7-pbr-1.8.1/bin${PATH:+:}$PATH
exec -a "$0" /nix/store/bd2wijgnwxan0dq3ix32wj73sjm0m4zp-python2.7-tensorflow/lib/python2.7/site-packages/tensorflow/python/._pywrap_tensorflow.so-wrapped "${extraFlagsArray[@]}" "$@"
```
