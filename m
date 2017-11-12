From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudnn*_cudatoolkit*: use public NVIDIA mirror
Date: Sun, 12 Nov 2017 16:14:07 +0000
Message-ID: <31551.c343747968@nixpkgs.nixlore.dev>
In-Reply-To: <31551@nixpkgs.nixlore.dev>
References: <31551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31551#issuecomment-343747968
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would including the license in the meta be acceptable? Or print it while the package is being built?
edit:
```
[nix-shell:~/Downloads/cuda-centos7-f6f245a7021a77b875df0165de9ba2e1cd3ea342]$ ~/.gem/ruby/2.3.0/bin/licensee
License: Other
Matched files: ["LICENSE"]
LICENSE:
  Content hash: 7b9a4f39cac1caafd2220db5aa686606a1267ae5
  Attribution: Copyright (c) 2017, NVIDIA CORPORATION. All rights reserved.
  License: Other
  Closest licenses:
    * BSD-3-Clause similarity: 97.87%
```

So it's a BSD license. I'll add that when I fix the hash.
Would this work?
`license = licenses.unfree ++ licenses.bsd3;`
