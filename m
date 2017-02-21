From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cmake cannot find ncurses
Date: Tue, 21 Feb 2017 12:19:57 +0000
Message-ID: <23039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23039
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`cmake` is not able to find the ncurses package.

### Steps to reproduce
```
$ mkdir -p /tmp/test

$ cd /tmp/test/

$ echo -e 'cmake_minimum_required(VERSION 3.6)\nfind_package(Curses REQUIRED)' > CMakeLists.txt

$ nix-shell -p ncurses

$ cmake .
-- The C compiler identification is GNU 5.4.0
-- The CXX compiler identification is GNU 5.4.0
-- Check for working C compiler: /run/current-system/sw/bin/cc
-- Check for working C compiler: /run/current-system/sw/bin/cc -- works
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Detecting C compile features
-- Detecting C compile features - done
-- Check for working CXX compiler: /run/current-system/sw/bin/c++
-- Check for working CXX compiler: /run/current-system/sw/bin/c++ -- works
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Detecting CXX compile features
-- Detecting CXX compile features - done
CMake Error at /nix/store/bys9rpjlg0jq98kzzsa8ldbswlhxnf9f-cmake-3.7.1/share/cmake-3.7/Modules/FindPackageHandleStandardArgs.cmake:138 (message):
  Could NOT find Curses (missing: CURSES_LIBRARY CURSES_INCLUDE_PATH)
Call Stack (most recent call first):
  /nix/store/bys9rpjlg0jq98kzzsa8ldbswlhxnf9f-cmake-3.7.1/share/cmake-3.7/Modules/FindPackageHandleStandardArgs.cmake:378 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/bys9rpjlg0jq98kzzsa8ldbswlhxnf9f-cmake-3.7.1/share/cmake-3.7/Modules/FindCurses.cmake:196 (FIND_PACKAGE_HANDLE_STANDARD_ARGS)
  CMakeLists.txt:2 (find_package)


-- Configuring incomplete, errors occurred!
See also "/tmp/test/CMakeFiles/CMakeOutput.log".
```
cc @mornfall @ttuegel @wkennington

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
`17.03pre101267.a9584c9 (Gorilla)`

* Nix version: (run `nix-env --version`)
`nix-env (Nix) 1.11.6`

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
`"17.03pre101636.183eeb3"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23039
