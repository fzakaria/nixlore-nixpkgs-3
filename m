From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin: stdenv-bootstrap-tools and cc-wrapper test failures
Date: Sun, 06 Jan 2019 14:23:13 +0000
Message-ID: <53496.c451745402@nixpkgs.nixlore.dev>
In-Reply-To: <53496@nixpkgs.nixlore.dev>
References: <53496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53496#issuecomment-451745402
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's caused by https://github.com/NixOS/nixpkgs/commit/adcf4aa5241f8dc37195d9bcbce27a80b913a512. The older 3.8 and 3.9 (which are both broken) are patching CMake.lists. We can probably just revert it for those, I don't think lldb works for those.

```
$ nix log -f. llvm_39 | grep substitute
substituteStream(): WARNING: pattern 'set(_install_name_dir INSTALL_NAME_DIR "@rpath")' doesn't match anything in file 'CMakeLists.txt'
substituteStream(): WARNING: pattern '${_IMPORT_PREFIX}/lib/libLLVM-' doesn't match anything in file '/nix/store/qfh6vhy00bdw3k8k7jm4aix2asiwckn6-llvm-3.9.1/lib/cmake/llvm/LLVMExports-release.cmake'
```
