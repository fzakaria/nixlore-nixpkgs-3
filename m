From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't build bazel on non-NixOS
Date: Thu, 08 Aug 2019 04:02:42 +0000
Message-ID: <66311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66311
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I am trying to install tensorflow (nixpkgs-unstable) which depends on bazel. I am on RHEL7. It looks like bazel is not in the binary cache so nix starts building it and fails:

```
...
[1,797 / 1,797] checking cached actions
INFO: Build completed successfully, 1797 total actions
INFO: Build completed successfully, 1797 total actions
WARNING: --batch mode is deprecated. Please instead explicitly shut down your Bazel server using the command "bazel shutdown".
DEBUG: /opt/revr/tmp/nix-build-bazel-0.28.0.drv-0/bazel_keln5Uso/out/external/build_bazel_rules_nodejs/internal/common/check_bazel_version.bzl:49:5: 
Current Bazel is not a release version, cannot check for compatibility.
DEBUG: /opt/revr/tmp/nix-build-bazel-0.28.0.drv-0/bazel_keln5Uso/out/external/build_bazel_rules_nodejs/internal/common/check_bazel_version.bzl:51:5: Make sure that you are running at least Bazel 0.17.1.

Build successful! Binary is here: /opt/revr/tmp/nix-build-bazel-0.28.0.drv-0/bazel_src/output/bazel
FATAL: $USER is not set, and unable to look up name of current user: (error: 0): Success
builder for '/nix/store/lklxx2jnrx3ad7h78ic18vda66p17g7w-bazel-0.28.0.drv' failed with exit code 36
```

**To Reproduce**
Steps to reproduce the behavior:

0. RedHat Enterprise Linux 7.4
1. nix-env -iA nixpkgs.bazel

**Additional context**
The inability to determine current user points to LDAP/SSSD on RedHat. Why would the build process for bazel need to query the user's info? bazel is the only package that experiences this issue.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 3.10.0-693.33.1.el7.x86_64, Red Hat Enterprise Linux Server, 7.4 (Maipo)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(nixadm): `"nixpkgs-19.09pre187222.002b853782e"`
 - nixpkgs: `/u/nixadm/.nix-defexpr/channels_nixadm/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
bazel
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66311
