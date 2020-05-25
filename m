From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libressl: add 3.1.3, default to it, remove 2.9
Date: Mon, 25 May 2020 20:41:03 +0000
Message-ID: <88195.c633710594@nixpkgs.nixlore.dev>
In-Reply-To: <88195@nixpkgs.nixlore.dev>
References: <88195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88195#issuecomment-633710594
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking a look!

> But, wasm-pack's failure is more actionable: https://logs.nix.ci/?key=nixos/nixpkgs.88195&attempt_id=88b84284-44e8-4d93-8105-08c64ddc3430 . I think the proper fix for it will be making it switch to openssl. Could you please test this locally before pushing?

This is the result of a conservative compatibility check in `rust-openssl`. Compatibility is actually fine, but `rust-openssl` refuses to compile with anything that is not explicitly listed in its source. This was fixed upstream for LibreSSL 3.1 in https://github.com/sfackler/rust-openssl/pull/1271, which is part of the `openssl-sys-v0.9.57` crate. I could switch to OpenSSL, but we will likely run into the same problem at the next OpenSSL version bump.

Is there a way to override a single crate for a Rust project? I suppose we can patch `Cargo.lock` ... how is this handled in other situations?

Probably switching to OpenSSL is the quick fix, what do you think @doronbehar?

**Edit**: Yet another alternative would be to make `wasm-pack` depend on `libressl_3_0` explicitly, rather than on `libressl`. It would need to be updated when `libressl_3_0` is no longer supported then.
