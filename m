From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromiumDev: doesn't build
Date: Sat, 01 Jun 2019 03:54:39 +0000
Message-ID: <62347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62347
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`chromiumDev` isn't building on `nixos-unstable`:

```
./media/tools/constrained_network_server/cns_test.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/dq7zwi5phgbdlr19l2iy3bbffhvgnilj-python-2.7.16/bin/python"
./media/cast/test/utility/netload.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/dq7zwi5phgbdlr19l2iy3bbffhvgnilj-python-2.7.16/bin/python"
./media/cast/test/utility/shadow.sh: interpreter directive changed from "/bin/sh" to "/nix/store/x0mlaj4z4ciycaycfwc36l1932mwywfj-bash-4.4-p23/bin/sh"
./courgette/analyze_mem_test: interpreter directive changed from "/bin/bash" to "/nix/store/x0mlaj4z4ciycaycfwc36l1932mwywfj-bash-4.4-p23/bin/bash"
./courgette/run_mem_test: interpreter directive changed from "/bin/bash" to "/nix/store/x0mlaj4z4ciycaycfwc36l1932mwywfj-bash-4.4-p23/bin/bash"
./courgette/analyze_stress_test: interpreter directive changed from "/bin/bash" to "/nix/store/x0mlaj4z4ciycaycfwc36l1932mwywfj-bash-4.4-p23/bin/bash"
./courgette/run_stress_test: interpreter directive changed from "/bin/bash" to "/nix/store/x0mlaj4z4ciycaycfwc36l1932mwywfj-bash-4.4-p23/bin/bash"
./courgette/stress_test_common: interpreter directive changed from "/bin/bash" to "/nix/store/x0mlaj4z4ciycaycfwc36l1932mwywfj-bash-4.4-p23/bin/bash"
configuring
ERROR at //build/timestamp.gni:31:19: Script returned non-zero exit code.
build_timestamp = exec_script(compute_build_timestamp,
                  ^----------
Current dir: /build/chromium-76.0.3788.1/out/Release/
Command: python /build/chromium-76.0.3788.1/build/compute_build_timestamp.py default
Returned 1.
stderr:

  File "/build/chromium-76.0.3788.1/build/compute_build_timestamp.py", line 102
    print SOURCE_DATE_EPOCH
                          ^
SyntaxError: invalid syntax

See //base/BUILD.gn:33:1: whence it was imported.
import("//build/timestamp.gni")
^-----------------------------
See //BUILD.gn:67:5: which caused the file to be included.
    "//base:base_perftests",
    ^----------------------
builder for '/nix/store/smhvbmcwck86nrkj01dx00fj4gai1428-chromium-unwrapped-76.0.3788.1.drv' failed with exit code 1
cannot build derivation '/nix/store/q826f06gw2g91mrhnrkz4jni7lv5cf47-chromium-dev-76.0.3788.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/q826f06gw2g91mrhnrkz4jni7lv5cf47-chromium-dev-76.0.3788.1.drv' failed

```

Full log: https://gist.github.com/73c8ced344698f68058727a69efe9db7


### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62347
