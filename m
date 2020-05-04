From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kodi build fails
Date: Mon, 04 May 2020 12:49:38 +0000
Message-ID: <86770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86770
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

kodi build fails.

**To Reproduce**

Using the current `master` branch:
```
nix build -f https://github.com/NixOS/nixpkgs/archive/2fb5dac372fedd482ef3c65b608810bb7dd45083.tar.gz kodi
```

Log:

```
builder for '/nix/store/8r256llh459a0s9bs4d4agwgbvbk6db5-kodi-18.6.drv' failed with exit code 1; last 10 log lines:
    /nix/store/f4vmcp2c20mq7vj4jjm70ps3nnm09mfa-cmake-3.17.0/share/cmake-3.17/Modules/FindPackageHandleStandardArgs.cmake:445 (_FPHSA_FAILURE_MESSAGE)
    cmake/modules/FindXRandR.cmake:29 (find_package_handle_standard_args)
    cmake/scripts/common/Macros.cmake:366 (find_package)
    cmake/scripts/common/Macros.cmake:380 (find_package_with_ver)
    CMakeLists.txt:172 (core_require_dep)


  -- Configuring incomplete, errors occurred!
  See also "/build/source/build/CMakeFiles/CMakeOutput.log".
  See also "/build/source/build/CMakeFiles/CMakeError.log".
cannot build derivation '/nix/store/a6mwrvc4hx6nx16jcazpg22ih0rah35x-kodi-with-plugins-18.6.drv': 1 dependencies couldn't be built
error: build of '/nix/store/a6mwrvc4hx6nx16jcazpg22ih0rah35x-kodi-with-plugins-18.6.drv' failed
```

**Expected behavior**

kodi building fine


**Notify maintainers**

@domenkozar @titanous @edwtjo @peterhoeg @sephalon

**Metadata**

```
$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/d27ihabal1lgajnjj56i0kg02fnavs5a-bash-interactive-4.4-p23-dev
copying path '/nix/store/d27ihabal1lgajnjj56i0kg02fnavs5a-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.28, NixOS, 20.09.git.ae6bdcc5358 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-20.09pre216896.0729b8c55e0"`
 - channels(jluttine): `""`
 - nixpkgs: `/etc/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: kodi
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86770
