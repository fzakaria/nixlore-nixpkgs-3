From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromiumDev: doesn't build (part 2)
Date: Wed, 26 Jun 2019 23:23:52 +0000
Message-ID: <63836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63836
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
1. Update Chromium's upstream info (`cd pkgs/applications/networking/browsers/chromium; ./update.sh`)
2. Try to build it. `nix-build -A chromiumDev`


Result:
```
...
./testing/scripts/checkdeps.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/k4gf6ajykc2i8zp2zk5x0h7mf4r08cv6-python-2.7.16/bin/python"                                                   
./testing/scripts/grit_python_unittests.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/k4gf6ajykc2i8zp2zk5x0h7mf4r08cv6-python-2.7.16/bin/python"                                       
./testing/scripts/headless_python_unittests.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/k4gf6ajykc2i8zp2zk5x0h7mf4r08cv6-python-2.7.16/bin/python"                                   
./testing/scripts/check_network_annotations.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/k4gf6ajykc2i8zp2zk5x0h7mf4r08cv6-python-2.7.16/bin/python"                                   
./testing/scripts/run_gpu_integration_test_as_googletest.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/k4gf6ajykc2i8zp2zk5x0h7mf4r08cv6-python-2.7.16/bin/python"                      
configuring
ERROR Unresolved dependencies.
//third_party/perfetto/gn:zlib(//build/toolchain/linux:clang_x64)                                         
  needs //third_party/zlib:zlib_config(//build/toolchain/linux:clang_x64)                                 

builder for '/nix/store/4rr6jdym1zzk1xi639py3dyl34ykhjw3-chromium-unwrapped-77.0.3833.0.drv' failed with exit code 1
cannot build derivation '/nix/store/91m7k31fhq61scmfkhlv6c0j6ch1vz0g-chromium-dev-77.0.3833.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/91m7k31fhq61scmfkhlv6c0j6ch1vz0g-chromium-dev-77.0.3833.0.drv' failed         


```


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63836
