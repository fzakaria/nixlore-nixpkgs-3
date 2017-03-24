From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualbox VMs unable to open Pulseaudio device
Date: Fri, 24 Mar 2017 02:01:08 +0000
Message-ID: <24259.c288912475@nixpkgs.nixlore.dev>
In-Reply-To: <24259@nixpkgs.nixlore.dev>
References: <24259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24259#issuecomment-288912475
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks (due to 32-bit support):
```
Checking for 32-bit support:
  Cannot compile 32-bit applications (missing headers and/or libraries)!
  Check the file /tmp/nix-build-virtualbox-5.1.14.drv-0/VirtualBox-5.1.14/configure.log for detailed error information.
Check /tmp/nix-build-virtualbox-5.1.14.drv-0/VirtualBox-5.1.14/configure.log for details
note: keeping build directory ‘/tmp/nix-build-virtualbox-5.1.14.drv-0’
```
..and `/tmp/nix-build-virtualbox-5.1.14.drv-0/VirtualBox-5.1.14/configure.log` has:
```
***** Checking 32-bit support *****
compiling the following source file:
#include <stdint.h>
int main(void)
{
  return 0;
}
using the following command line:
gcc -m32 -O -Wall -o /tmp/nix-build-virtualbox-5.1.14.drv-0/VirtualBox-5.1.14/.tmp_out /tmp/nix-build-virtualbox-5.1.14.drv-0/VirtualBox-5.1.14/.tmp_src.c
/nix/store/k8c23rwbrril65rmm7z1036h2makk012-binutils-2.28/bin/ld: skipping incompatible /nix/store/z8xq71fmsdam7ffnrr7fvwawbih9pdvi-libpulseaudio-10.0/lib/libpulse.so when searching for -lpulse
/nix/store/k8c23rwbrril65rmm7z1036h2makk012-binutils-2.28/bin/ld: cannot find -lpulse
/nix/store/k8c23rwbrril65rmm7z1036h2makk012-binutils-2.28/bin/ld: skipping incompatible /nix/store/70zskj45rhs1bamfhb5dg7vgyg4kcdl8-glibc-multi-2.25/lib/libgcc_s.so when searching for -lgcc_s
/nix/store/k8c23rwbrril65rmm7z1036h2makk012-binutils-2.28/bin/ld: skipping incompatible /nix/store/x677ri0l5sav9plcj6hfbp86bdazj49x-gcc-5.4.0-lib/lib64/libgcc_s.so when searching for -lgcc_s
/nix/store/k8c23rwbrril65rmm7z1036h2makk012-binutils-2.28/bin/ld: skipping incompatible /nix/store/70zskj45rhs1bamfhb5dg7vgyg4kcdl8-glibc-multi-2.25/lib/libc.so when searching for -lc
collect2: error: ld returned 1 exit status
```
..aaand `configure` has this:
```
#
# Check if we are able to build 32-bit applications (needed for the guest additions)
#
check_32bit()
{
  test_header "32-bit support"
```
So the 32 bit support is here to stay.
