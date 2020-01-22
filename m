From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.cmd2: 0.9.22 -> 0.9.23
Date: Wed, 22 Jan 2020 19:30:23 +0000
Message-ID: <78271.c577347505@nixpkgs.nixlore.dev>
In-Reply-To: <78271@nixpkgs.nixlore.dev>
References: <78271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78271#issuecomment-577347505
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
1 package failed to build:
python38Packages.optuna

5 package built:
python37Packages.cliff python37Packages.cmd2 python37Packages.optuna python38Packages.cliff python38Packages.cmd2
```

According to the log tensorflow doesn't compile but its unrelated so I believe it is fine to merge
```
^M^M^M^M^MERROR: /build/source/tensorflow/python/BUILD:329:1: C++ compilation of rule '//tensorflow/python:bfloat16_lib' failed (Exit 1)
[7,140 / 7,161] 3 actions running
    Compiling tensorflow/python/lib/core/py_seq_tensor.cc; 2s local
    Compiling tensorflow/compiler/mlir/lite/tf_to_tfl_flatbuffer.cc; 1s local
    Compiling .../mlir/lite/python/graphdef_to_tfl_flatbuffer.cc; 0s local
^M^M^M^Mtensorflow/python/lib/core/bfloat16.cc:362:1: error: cannot convert 'std::nullptr_t' to 'Py_ssize_t' {aka 'long int'} in initialization
  362 | };
      | ^
```
