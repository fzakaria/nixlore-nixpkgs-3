From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gazeboSim 6 failing on master
Date: Sat, 23 Apr 2016 10:06:42 +0000
Message-ID: <14921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14921
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Gazebo installation fails on latest master
### Steps to reproduce

clone master. cd to folder, then:
`nix-env -f . -iA gazeboSimulator`
## Technical details

```
CMake Error at /nix/store/7s2qrfb4aywnqr8pf2gb2vgfv8jzs9wq-sdformat-3.7.0/lib/cmake/sdformat/SDFormatConfig.cmake:20 (message):
  Library 'sdformat' in package SDFormat is not installed properly
Call Stack (most recent call first):
  cmake/SearchForStuff.cmake:480 (find_package)
  CMakeLists.txt:128 (include)
```
- System: 16.09pre79453.32b7b00 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre79453.32b7b00"

cc:
@therealpxc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14921
