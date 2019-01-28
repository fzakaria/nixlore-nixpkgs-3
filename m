From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cuneiform broken on aarch64-linux due to incomplete RUNPATH
Date: Mon, 28 Jan 2019 14:06:31 +0000
Message-ID: <54793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54793
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Preliminaries
To run `aarch64-linux` binaries and builds on foreign architectures, add this snippet to your NixOS config:
```nix
{
  imports = let
    repo = builtins.fetchTarball {
      url = "https://github.com/cleverca22/nixos-configs/archive/738e551c261fce79869c92723ded657b0346e0e1.tar.gz";
      sha256 = "0scscnrmasxqssp2a7vxvgx491w1bhqx7pljlr8arjjnk5w5938f";
    };
  in
    [ "${repo}/qemu.nix" ];

  qemu-user.aarch64 = true;
}
```
### Reproduce
```bash
cu_arm=$(nix-build '<nixpkgs>' --no-out-link --argstr system aarch64-linux -A cuneiform)
cu_x64=$(nix-build '<nixpkgs>' --no-out-link --argstr system x64_64-linux  -A cuneiform)

$cu_arm/bin/cuneiform
# Result:
# error while loading shared libraries: libcuneiform.so.0: cannot open shared object file: No such file or directory
```
Inspecting the binaries reveals that `${cuniform}/lib` is missing from `RUNPATH`:
```bash
# Lib path is present on x64
readelf -d $cu_x64/bin/cuneiform | grep RUNPATH
# [/nix/store/924dyc20kzy3mzj2196lxds3l3cly9vq-cuneiform-1.1.0/lib64:...]

# But missing on ARM
readelf -d $cu_arm/bin/cuneiform | grep RUNPATH
# [/nix/store/yxsr5jyl15h90bcwin47gprndyic5svj-glibc-2.27/lib:/nix/store/imyp31s6wg3wsgdxrj0gwfidsh5llf9b-gcc-7.4.0-lib/lib]

```
Manually setting the library path fixes it:
```bash
LD_LIBRARY_PATH=$cu_arm/lib $cu_arm/bin/cuneiform
```
cc: @matthewbauer, @7c6f434c

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54793
