From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build bazel on non-NixOS
Date: Thu, 08 Aug 2019 20:14:45 +0000
Message-ID: <66311.c519670823@nixpkgs.nixlore.dev>
In-Reply-To: <66311@nixpkgs.nixlore.dev>
References: <66311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66311#issuecomment-519670823
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here, on RHEL6-like (without LDAP or such) I get a bit further into the build:
```
...
[1,797 / 1,797] checking cached actions
INFO: Build completed successfully, 1797 total actions
INFO: Build completed successfully, 1797 total actions
WARNING: --batch mode is deprecated. Please instead explicitly shut down your Bazel server using the command "bazel shutdown".
DEBUG: /tmp/veprbl/nix-build-bazel-0.28.0.drv-0/bazel_5uxAfaU7/out/external/build_bazel_rules_nodejs/internal/common/check_bazel_version.bzl:49:5: 
Current Bazel is not a release version, cannot check for compatibility.
DEBUG: /tmp/veprbl/nix-build-bazel-0.28.0.drv-0/bazel_5uxAfaU7/out/external/build_bazel_rules_nodejs/internal/common/check_bazel_version.bzl:51:5: Make sure that you are running at least Bazel 0.17.1.

Build successful! Binary is here: /tmp/veprbl/nix-build-bazel-0.28.0.drv-0/bazel_src/output/bazel
WARNING: failed to get resource limit 7: Function not implemented
WARNING: failed to get resource limit 6: Function not implemented
Extracting Bazel installation...
WARNING: --batch mode is deprecated. Please instead explicitly shut down your Bazel server using the command "bazel shutdown".
installing
post-installation fixup
patching script interpreter paths in /nix/store/gfjwdkkdfq0c5vvgbx4kmsh48bk4qz2h-bazel-0.28.0
checking for references to /tmp/veprbl/nix-build-bazel-0.28.0.drv-0/ in /nix/store/gfjwdkkdfq0c5vvgbx4kmsh48bk4qz2h-bazel-0.28.0...
running install tests
$TEST_TMPDIR defined: output root default is '/tmp/veprbl/nix-build-bazel-0.28.0.drv-0' and max_idle_secs default is '15'.
WARNING: failed to get resource limit 7: Function not implemented
WARNING: failed to get resource limit 6: Function not implemented
Extracting Bazel installation...
Starting local Bazel server and connecting to it...
Server crashed during startup. Now printing /tmp/veprbl/nix-build-bazel-0.28.0.drv-0/_bazel_veprbl/3dcbaef91c45d8a67978b731bb174c0b/server/jvm.out
library initialization failed - unable to get max # of allocated fds
builder for '/nix/store/vn3iql98l0hv32aj6zc5hqb164h5xy2h-bazel-0.28.0.drv' failed with exit code 37
```

@alexvorobiev What happens if you set USER attribute in the bazel derivation?
