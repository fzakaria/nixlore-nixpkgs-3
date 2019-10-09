From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mariadb and mariadb-client fail on darwin due to redundant patches
Date: Wed, 09 Oct 2019 07:20:33 +0000
Message-ID: <70835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70835
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
MariaDB fails to build on Darwin because [this patch](https://github.com/NixOS/nixpkgs/blob/6dc7f20f85b584410d171b71cd074b60ac65307e/pkgs/servers/sql/mariadb/cmake-without-plugin-auth-pam.patch) is redundant with [this prePatch call to substituteInPlace](https://github.com/NixOS/nixpkgs/blob/6dc7f20f85b584410d171b71cd074b60ac65307e/pkgs/servers/sql/mariadb/default.nix#L45-L46).
```
applying patch /nix/store/ibrkvl2yb2cpni1as9haxzjqhxwb9smq-cmake-without-plugin-auth-pam.patch
patching file cmake/build_configurations/mysql_release.cmake
Hunk #1 FAILED at 121.
1 out of 1 hunk FAILED -- saving rejects to file cmake/build_configurations/mysql_release.cmake.rej
```
Full Logs
```
nix-shell -p mariadb-client
these derivations will be built:
  /nix/store/2hlyqxws2mkc25f89d79w8n41lqdp34f-mariadb-client-10.3.18.drv
building '/nix/store/2hlyqxws2mkc25f89d79w8n41lqdp34f-mariadb-client-10.3.18.drv'...
unpacking sources
unpacking source archive /nix/store/pmrmy8zgypwnz4s1z93p63ydrkh6nfz1-mariadb-10.3.18.tar.gz
source root is mariadb-10.3.18
setting SOURCE_DATE_EPOCH to timestamp 1567961581 of file mariadb-10.3.18/zlib/zutil.h
patching sources
applying patch /nix/store/zfcalz500cqb643g5hl8jzj7kamn2k6w-cmake-includedir.patch
patching file include/CMakeLists.txt
applying patch /nix/store/q72x2f32k8sfd98isayg04kzbqvfc35r-cmake-libmariadb-includedir.patch
patching file libmariadb/mariadb_config/mariadb_config.c.in
applying patch /nix/store/9bmshjhjniszibs9ynywhm91h9vji27y-ee91b2c98a63acb787114dee4f2694e154630928.patch
patching file libmariadb/plugins/auth/CMakeLists.txt
applying patch /nix/store/min5yn51w8bq4j4yhfay80gi3xan83by-cmake-plugin-includedir.patch
patching file cmake/plugin.cmake
Hunk #1 succeeded at 35 (offset 1 line).
applying patch /nix/store/ibrkvl2yb2cpni1as9haxzjqhxwb9smq-cmake-without-plugin-auth-pam.patch
patching file cmake/build_configurations/mysql_release.cmake
Hunk #1 FAILED at 121.
1 out of 1 hunk FAILED -- saving rejects to file cmake/build_configurations/mysql_release.cmake.rej
builder for '/nix/store/2hlyqxws2mkc25f89d79w8n41lqdp34f-mariadb-client-10.3.18.drv' failed with exit code 1
error: build of '/nix/store/2hlyqxws2mkc25f89d79w8n41lqdp34f-mariadb-client-10.3.18.drv' failed
```
**To Reproduce**
1. `nix-shell -p mariadb-client`

**Metadata**
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.0.0, macOS 10.15`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixpkgs-20.03pre194957.bef773ed53f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: mariadb
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70835
