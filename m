From: "qolii" <qolii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update for rust crate `openssl-sys` (for libressl-2.8 compat)
Date: Sat, 08 Dec 2018 01:32:11 +0000
Message-ID: <51686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51686
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The current version of `openssl-sys` in Nixpkgs appears to be 0.9.35, whereas the current upstream version is 0.9.39.

When I try to build cargo against libressl 2.8.2, I get the failure:
```
error: failed to run custom build command for `openssl-sys v0.9.35`
process didn't exit successfully: `/build/rustc-1.30.1-src/src/target/release/build/openssl-sys-7e1244a0ebda6ab5/build-script-main` (exit code: 101)
--- stdout
cargo:rerun-if-env-changed=X86_64_UNKNOWN_LINUX_GNU_OPENSSL_LIB_DIR
cargo:rerun-if-env-changed=OPENSSL_LIB_DIR
cargo:rerun-if-env-changed=X86_64_UNKNOWN_LINUX_GNU_OPENSSL_INCLUDE_DIR
cargo:rerun-if-env-changed=OPENSSL_INCLUDE_DIR
cargo:rerun-if-env-changed=X86_64_UNKNOWN_LINUX_GNU_OPENSSL_DIR
cargo:rerun-if-env-changed=OPENSSL_DIR
cargo:rustc-link-search=native=/nix/store/nfv06wd4ss4rc8abmjxij3mas6kxjvy0-libressl-2.8.2/lib
cargo:rustc-link-lib=ssl
cargo:rustc-link-lib=crypto
OPT_LEVEL = Some("2")
TARGET = Some("x86_64-unknown-linux-gnu")
HOST = Some("x86_64-unknown-linux-gnu")
CC_x86_64-unknown-linux-gnu = None
CC_x86_64_unknown_linux_gnu = None
HOST_CC = None
CC = Some("gcc")
CFLAGS_x86_64-unknown-linux-gnu = None
CFLAGS_x86_64_unknown_linux_gnu = None
HOST_CFLAGS = None
CFLAGS = None
DEBUG = Some("false")
running: "gcc" "-O2" "-ffunction-sections" "-fdata-sections" "-fPIC" "-m64" "-I" "/nix/store/vvr23nsdx3wskq1mdaax4w63hylq1l3i-libressl-2.8.2-dev/include" "-Wall" "-Wextra" "-E" "/build/rustc-1.30.1-src/src/target/release/build/openssl-sys-7829372f3890acae/out/expando.c"
exit code: 0
cargo:rustc-cfg=osslconf="OPENSSL_NO_BUF_FREELISTS"
cargo:rustc-cfg=osslconf="OPENSSL_NO_COMP"
cargo:rustc-cfg=osslconf="OPENSSL_NO_KRB5"
cargo:rustc-cfg=osslconf="OPENSSL_NO_PSK"
cargo:rustc-cfg=osslconf="OPENSSL_NO_RFC3779"
cargo:rustc-cfg=osslconf="OPENSSL_NO_SRP"
cargo:rustc-cfg=osslconf="OPENSSL_NO_SSL3_METHOD"
cargo:conf=OPENSSL_NO_BUF_FREELISTS,OPENSSL_NO_COMP,OPENSSL_NO_KRB5,OPENSSL_NO_PSK,OPENSSL_NO_RFC3779,OPENSSL_NO_SRP,OPENSSL_NO_SSL3_METHOD
cargo:rustc-cfg=libressl
cargo:rustc-cfg=libressl251
cargo:rustc-cfg=libressl261
cargo:rustc-cfg=libressl270
cargo:rustc-cfg=libressl273
cargo:libressl_version_number=2080200f

--- stderr
thread 'main' panicked at '

This crate is only compatible with OpenSSL 1.0.1 through 1.1.1, or LibreSSL 2.5
through 2.7, but a different version of OpenSSL was found. The build is now aborting
due to this version mismatch.
```

However, the [documentation](https://docs.rs/openssl/0.10.15/openssl/) says 2.8 should be supported, so I think that updating to the latest should fix this.

However, I've looked a little at updating this myself, and am quite lost in the Rust infrastructure. So this is more a request for anyone out there who knows how to do this...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51686
