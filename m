From: "dredozubov" <dredozubov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildEnv.pl problems
Date: Tue, 07 Jun 2016 16:13:32 +0000
Message-ID: <16048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16048
X-GitHub-Login: dredozubov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When i try to install binutils, this happens:
```
% nix-env -f "<nixpkgs>" -iA binutils --show-trace
installing ‘cctools-binutils-darwin’
building path(s) ‘/nix/store/r6dq1hy9a9kzmrz36cscyjy05frm36nw-user-environment’
Wide character in die at /nix/store/64jc9gd2rkbgdb4yjx3nrgc91bpjj5ky-buildenv.pl line 87.
error creating link ‘/nix/store/r6dq1hy9a9kzmrz36cscyjy05frm36nw-user-environment/share’: File exists at /nix/store/64jc9gd2rkbgdb4yjx3nrgc91bpjj5ky-buildenv.pl line 87.
builder for ‘/nix/store/hbwm86gy1911viszpab0d03n6zdpsy2m-user-environment.drv’ failed with exit code 17
error: build of ‘/nix/store/hbwm86gy1911viszpab0d03n6zdpsy2m-user-environment.drv’ failed
```
### Steps to reproduce

`nix-env -f "<nixpkgs>" -iA binutils`
## Technical details
- System: OS X 10.10.5
- Nix version: 1.11.2
- Nixpkgs version: 16.09pre83147.df89584

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16048
