From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_rpm-ostree:_2018.5_=E2=86=92_2019.1?=
Date: Fri, 23 Nov 2018 14:17:48 +0000
Message-ID: <50953.c441251923@nixpkgs.nixlore.dev>
In-Reply-To: <50953@nixpkgs.nixlore.dev>
References: <50953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50953#issuecomment-441251923
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/projectatomic/rpm-ostree/issues/1683 added vendored deps. Apparently it is not enough:

```
cd ./rust && \
  export CARGO_TARGET_DIR=/build/rpm-ostree-2018.9/target && \
    target_subdir=/build/rpm-ostree-2018.9/target/release; \
  if test -d "${target_subdir}" && [ "$(stat -c '%u' ${target_subdir})" != "$(id -u)" ]; then echo "mismatched uids on build"; exit 1; fi && \
  /nix/store/s65vzzrmplsyjdvk3ajhc8c3sxxpdbwf-cargo-1.30.0/bin/cargo build  --release
    Updating git repository `https://github.com/jlebon/rust-systemd`
warning: spurious network error (2 tries remaining): [6] Couldn't resolve host name (Could not resolve host: github.com); class=Net (12)
warning: spurious network error (1 tries remaining): [6] Couldn't resolve host name (Could not resolve host: github.com); class=Net (12)
error: failed to resolve patches for `https://github.com/rust-lang/crates.io-index`

Caused by:
  failed to load source for a dependency on `systemd`

Caused by:
  Unable to update https://github.com/jlebon/rust-systemd?branch=pr/add-monotonic

Caused by:
  failed to clone into: /homeless-shelter/.cargo/git/db/rust-systemd-53d8a6c666c80052

Caused by:
  [6] Couldn't resolve host name (Could not resolve host: github.com); class=Net (12)
make[2]: *** [Makefile:5287: /build/rpm-ostree-2018.9/target/release/librpmostree_rust.a] Error 101
make[2]: Leaving directory '/build/rpm-ostree-2018.9'
make[1]: *** [Makefile:4237: all-recursive] Error 1
make[1]: Leaving directory '/build/rpm-ostree-2018.9'
make: *** [Makefile:1762: all] Error 2
```
