From: "tulku" <tulku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik: 2026.5.6 -> 2026.8.7
Date: Sun, 13 Dec 2026 16:05:00 +0000
Message-ID: <580618.c7675582887@nixpkgs.nixlore.dev>
In-Reply-To: <580618@nixpkgs.nixlore.dev>
References: <580618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580618#issuecomment-7675582887
X-GitHub-Login: tulku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213160500.OampISiVEHQULhX7sGcCTn5mroak710cQWDLLjT0J7g@z>

A way to unblock this until AWS-LC publishes a FIPS 4 release: build authentik without FIPS.

authentik only needs FIPS when `compliance.fips.enabled` is set (default `false`). A `sed` in `postPatch` drops the `fips` features from `aws-lc-rs`, `rcgen` and `rustls`, so the worker links the regular Nixpkgs `aws-lc`. It fails the build if any `"fips"` is left, and can be dropped once a FIPS 4 release is packaged.

I used `sed` instead of a patch so that (hopefully) it doesn't need updating on every authentik release. `Cargo.lock` isn't patched: without `--locked`, cargo drops `aws-lc-fips-sys` on its own, so `cargoHash` is unchanged.

It includes @jvanbruegge's [proxy.patch](https://github.com/user-attachments/files/34172622/proxy.patch), plus two fixes for it: the proxy reuses the worker's FIPS `postPatch`, and gets `aws-lc` and `zstd` in `buildInputs`.

This is not a regression: the current 2026.5.6 package can't run in FIPS mode either. Our OpenSSL ships no `fips.so`, so `cryptography`'s `_enable_fips()` fails when `compliance.fips.enabled` is set.

Patch on top of this branch:  [authentik-nofips-on-pr.patch](https://github.com/user-attachments/files/36288612/authentik-nofips-on-pr.patch)

Tested on current master (the branch needs `pnpm_12`):
- `authentik.outposts.proxy` and `authentik.worker` build; `aws-lc-fips-sys` is not compiled, and both link `libcrypto-awslc.so.1`.
- With `AUTHENTIK_COMPLIANCE__FIPS__ENABLED=true`, both refuse to start (`A non fips crypto provider was installed`); with `false`, they start.

Unrelated to FIPS: with `proxy.patch`, the proxy's binary is `bin/authentik`, but `meta.mainProgram` is still `proxy`.
