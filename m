From: "timclemons" <timclemons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aws-sdk-cpp does not work with cmake's find_package()
Date: Mon, 30 Sep 2019 18:00:11 +0000
Message-ID: <70075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70075
X-GitHub-Login: timclemons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Attempting to use aws-sdk-cpp in nix-shell for development of a cmake-based project causes the build to fail with the following error:
```
CMake Error at /nix/store/fb5c1m733w8c4ci685nj4g5asdxwnmc9-aws-sdk-cpp-1.7.90-dev/lib/cmake/AWSSDK/AWSSDKConfig.cmake:97 (message):
  AWS SDK for C++ is missing, please install it first
Call Stack (most recent call first):
  CMakeLists.txt:3 (find_package)
```
**To Reproduce**
Steps to reproduce the behavior:
1. Create a shell.nix file with the following contents:
```
{ pkgs ? import <nixpkgs> {} }:
  pkgs.mkShell {
    buildInputs = [
      pkgs.gnumake
      pkgs.cmake
      pkgs.clang
      pkgs.aws-sdk-cpp
    ];
  }
```
2. In the same directory create a `CMakeLists.txt` with the following contents:
```
cmake_minimum_required(VERSION 3.15)
find_package(AWSSDK)
```
3. `nix-shell && mkdir build && cd build && cmake ..`

**Expected behavior**
Cmake would complete without error

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.75, NixOS, 20.03pre194293.2436c27541b (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(tclemons): `""`
 - channels(root): `"nixos-20.03pre194293.2436c27541b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - aws-sdk-cpp
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70075
