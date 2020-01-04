From: "Abdillah" <Abdillah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build LLDB in Android SDK failed: libssl and libcrypto not found
Date: Sat, 04 Jan 2020 07:35:34 +0000
Message-ID: <76925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76925
X-GitHub-Login: Abdillah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
LLDB is not provided by default in NixOS's Android SDK. On enabling this package, I found out that the `autopatchelf` command failed to discover `libssl` and `libcrypto`, resulting of the following trace.
```
setting RPATH to: /nix/store/cdcyz428v83ddh69r8vg3xh5ii9jnsd5-lldb-3.1.4508709/libexec/android-sdk/lldb/3.1/lib
searching for dependencies of /nix/store/cdcyz428v83ddh69r8vg3xh5ii9jnsd5-lldb-3.1.4508709/libexec/android-sdk/lldb/3.1/lib/python2.7/lib-dynload/grp.so
  libpython2.7.so.1.0 -> found: /nix/store/cdcyz428v83ddh69r8vg3xh5ii9jnsd5-lldb-3.1.4508709/libexec/android-sdk/lldb/3.1/lib/libpython2.7.so.1.0
setting RPATH to: /nix/store/cdcyz428v83ddh69r8vg3xh5ii9jnsd5-lldb-3.1.4508709/libexec/android-sdk/lldb/3.1/lib
searching for dependencies of /nix/store/cdcyz428v83ddh69r8vg3xh5ii9jnsd5-lldb-3.1.4508709/libexec/android-sdk/lldb/3.1/lib/python2.7/lib-dynload/unicodedata.so
  libpython2.7.so.1.0 -> found: /nix/store/cdcyz428v83ddh69r8vg3xh5ii9jnsd5-lldb-3.1.4508709/libexec/android-sdk/lldb/3.1/lib/libpython2.7.so.1.0
setting RPATH to: /nix/store/cdcyz428v83ddh69r8vg3xh5ii9jnsd5-lldb-3.1.4508709/libexec/android-sdk/lldb/3.1/lib
searching for dependencies of /nix/store/cdcyz428v83ddh69r8vg3xh5ii9jnsd5-lldb-3.1.4508709/libexec/android-sdk/lldb/3.1/lib/python2.7/lib-dynload/_collections.so
  libpython2.7.so.1.0 -> found: /nix/store/cdcyz428v83ddh69r8vg3xh5ii9jnsd5-lldb-3.1.4508709/libexec/android-sdk/lldb/3.1/lib/libpython2.7.so.1.0
setting RPATH to: /nix/store/cdcyz428v83ddh69r8vg3xh5ii9jnsd5-lldb-3.1.4508709/libexec/android-sdk/lldb/3.1/lib
searching for dependencies of /nix/store/cdcyz428v83ddh69r8vg3xh5ii9jnsd5-lldb-3.1.4508709/libexec/android-sdk/lldb/3.1/lib/python2.7/lib-dynload/_ssl.so
  libssl.so.1.0.0 -> not found!
  libcrypto.so.1.0.0 -> not found!
  libpython2.7.so.1.0 -> found: /nix/store/cdcyz428v83ddh69r8vg3xh5ii9jnsd5-lldb-3.1.4508709/libexec/android-sdk/lldb/3.1/lib/libpython2.7.so.1.0
builder for '/nix/store/l0j6acmvwgvykd0cfc83d33gip4ajaw2-lldb-3.1.4508709.drv' failed with exit code 1
error: build of '/nix/store/l0j6acmvwgvykd0cfc83d33gip4ajaw2-lldb-3.1.4508709.drv' failed
```
**To Reproduce**
Steps to reproduce the behavior:
1. Create a `lldb.nix` file with the following content,
```
{ pkgs ? import <nixpkgs> {} }:

(pkgs.androidenv.composeAndroidPackages {
  platformVersions = [ "28" ];
  abiVersions = [ "x86" "x86_64"];
  lldbVersions = [ "3.1.4508709" ];
}).lldb
```
2. Build using `nix-build lldb.nix`.

**Expected behavior**
Result in installed derivation.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.87, NixOS, 19.09.1505.a7aa5dbb194 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(fazbdillah): `"nixos-19.09.1589.57b7b019812"`
 - channels(root): `"nixos-19.09.1505.a7aa5dbb194"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
attribute:
- androidenv.composeAndroidPackages
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76925
