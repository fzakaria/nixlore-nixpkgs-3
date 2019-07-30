From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tensorflow: Hardcode a second search class.
Date: Tue, 30 Jul 2019 01:17:35 +0000
Message-ID: <65584.r268114744@nixpkgs.nixlore.dev>
In-Reply-To: <65584@nixpkgs.nixlore.dev>
References: <65584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65584#pullrequestreview-268114744
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM (although there might be a better way?)
fixes issue mentioned in PR comment
```
[nix-shell:~/.cache/nix-review/pr-65584]$ nix-shell ./nixpkgs -p python3Packages.tensorflowWithCuda --pure

[nix-shell:~/.cache/nix-review/pr-65584]$ python
Python 3.7.4 (default, Jul  8 2019, 18:31:06)
[GCC 7.4.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import tensorflow
>>> print(tensorflow.test.is_gpu_available())
2019-07-29 18:14:58.191109: I tensorflow/core/platform/cpu_feature_guard.cc:142] Your CPU supports instructions that this TensorFlow binary was not compiled to use: AVX2 FMA
2019-07-29 18:14:58.233082: I tensorflow/core/platform/profile_utils/cpu_utils.cc:94] CPU Frequency: 3600000000 Hz
2019-07-29 18:14:58.233665: I tensorflow/compiler/xla/service/service.cc:168] XLA service 0x514e30 executing computations on platform Host. Devices:
2019-07-29 18:14:58.233699: I tensorflow/compiler/xla/service/service.cc:175]   StreamExecutor device (0): <undefined>, <undefined>
2019-07-29 18:14:58.236173: I tensorflow/stream_executor/platform/default/dso_loader.cc:42] Successfully opened dynamic library libcuda.so.1
...
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
