From: "tlvince" <tlvince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Fri, 13 Nov 2026 23:27:32 +0000
Message-ID: <513841.c6867517501@nixpkgs.nixlore.dev>
In-Reply-To: <513841@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#issuecomment-6867517501
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261113232732.1CdVFFw3Wh2qU_PNo79uHEkHxhIykklTz_FuzCGs9h4@z>

This is throwing the following as of d4f25a3e562008648d45bcf2d70bcc7422cad84e

 ```
   error: Cannot build '/nix/store/…-tokenizers-c-0.1.0.drv'.
          Reason: builder failed with exit code 101.
   >   --- stderr
   >   thread 'main' (735) panicked at /build/cargo-vendor-dir/onig_sys-69.9.3/build.rs:281:17:
   >   Unable to find oniguruma in pkg-config, and RUSTONIG_SYSTEM_LIBONIG is set: Could not run
   >   `PKG_CONFIG_ALLOW_SYSTEM_LIBS=1 PKG_CONFIG_ALLOW_SYSTEM_CFLAGS=1 pkg-config --libs --cflags oniguruma 'oniguruma >= 6.9.3'`
   >   The pkg-config command could not be found.
   >   …
   >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
   > warning: build failed, waiting for other jobs to finish...
 ```

Likely related to https://github.com/NixOS/nixpkgs/pull/537108.

Adding oniguruma as a build input seems to do the job https://github.com/tlvince/nixpkgs/commit/81667973074333ff7f64347272f39c4c75b60209
