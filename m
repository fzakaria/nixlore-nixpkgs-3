From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 75.0.3770.80 -> 75.0.3770.90
Date: Tue, 18 Jun 2019 03:15:46 +0000
Message-ID: <63136.c502929071@nixpkgs.nixlore.dev>
In-Reply-To: <63136@nixpkgs.nixlore.dev>
References: <63136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63136#issuecomment-502929071
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I undid the additional `chromiumDev` bump because the very latest version does not build:

```
./ios/build/tools/convert_gn_xcodeproj.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/k4gf6ajykc2i8zp2zk5x0h7mf4r08cv6-python-2.7.16/bin/python"
./ios/build/tools/setup-gn.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/k4gf6ajykc2i8zp2zk5x0h7mf4r08cv6-python-2.7.16/bin/python"
configuring
ERROR Unresolved dependencies.
//third_party/perfetto/gn:zlib(//build/toolchain/linux:clang_x64)
  needs //third_party/zlib:zlib_config(//build/toolchain/linux:clang_x64)

builder for '/nix/store/aldllm7vfmjcah326yjhiw2wdri6i58m-chromium-unwrapped-77.0.3824.6.drv' failed with exit code 1
```

Maybe fixable, but I don't want to hold up the stable update.
