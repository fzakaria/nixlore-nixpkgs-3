From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-build can't build Haskell executables that depend on postgresql-libpq
Date: Fri, 03 Mar 2017 17:21:56 +0000
Message-ID: <23454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23454
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a Haskell project depending on the Haskell packages `opaleye` which depends on `postgresql-simple` which depends on `postgresql-libpq` (all Haskell pacakges).

In a `nix-shell`, the project builds fine with `cabal build` or `runhaskell Setup.hs build`, and I can run the executable.

But when using `nix-build`, the Haskell executable built does not start because it has the following `ldd`:

```
➤ ldd /nix/store/...-myexe-0.1.0.0/bin/myexe  | grep x86_64-linux-gnu/
	libssl.so.1.0.0 => /lib/x86_64-linux-gnu/libssl.so.1.0.0 (0x00007f5f9710b000)
	libcrypto.so.1.0.0 => /lib/x86_64-linux-gnu/libcrypto.so.1.0.0 (0x00007f5f96cc7000)
```

As you can see, this links against my Ubuntu system `libssl` instead of nix's SSL .so file. This is wrong (and all other entries in `ldd` link correctly against their nix .so files).

## Investigating the issue

I first thought that the problem is somehow related to how `nix-build` links my Haskell package.

I noticed that if I do `runhaskell Setup.hs build` inside a `nix-shell`, as opposed to running `nix-build`, then the problem does not exist. So I investigated the difference between the two, and found that `nix-build` passes `--enable-executable-dynamic` to Setup.hs (which enables dynamic linking of the final executable), while using plain `Setup.hs build` doesn't do that. This could also be observed by `ldd myexecutable | wc -l`, which for the `nix-build` version shows way more entries as all Haskell libraries are linked in dynamically in that case.

It is not clear to me yet why `--enable-executable-dynamic` is on by default in `nix-build`, as [this line](https://github.com/NixOS/nixpkgs/blob/4b77d425aa5970f39f0637894075d2df8c1575c8/pkgs/development/haskell-modules/generic-builder.nix#L22) says `enableSharedExecutables ? !isCross && (((ghc.isGhcjs or false) || stdenv.lib.versionOlder "7.7" ghc.version))` which I think should evaluate to `false` on my system. But setting `enableSharedExecutables = false;` explicitly for my project switches it over, so it seems that it does evaluate to `true` indeed by default -- weird. If anyone has insights about this, please let me know.

Anyway, so now that I have `enableSharedExecutables = false;` and as a result `--disable-executable-dynamic`, I get to the next error in `nix-build`:

```
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `SSLerrmessage':
(.text+0x38): undefined reference to `ERR_reason_error_string'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `initialize_SSL':
(.text+0x132): undefined reference to `SSLv23_method'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `initialize_SSL':
(.text+0x13a): undefined reference to `SSL_CTX_new'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `initialize_SSL':
(.text+0x15a): undefined reference to `SSL_CTX_ctrl'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `initialize_SSL':
(.text+0x16e): undefined reference to `SSL_CTX_ctrl'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `initialize_SSL':
(.text+0x1d8): undefined reference to `SSL_new'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `initialize_SSL':
(.text+0x1f5): undefined reference to `SSL_set_ex_data'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `initialize_SSL':
(.text+0x219): undefined reference to `BIO_new'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `initialize_SSL':
(.text+0x23d): undefined reference to `SSL_set_bio'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `initialize_SSL':
(.text+0x254): undefined reference to `BIO_int_ctrl'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `initialize_SSL':
(.text+0x263): undefined reference to `SSL_CTX_free'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `initialize_SSL':
(.text+0x2cc): undefined reference to `ENGINE_by_id'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `initialize_SSL':
(.text+0x2e4): undefined reference to `ENGINE_init'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `initialize_SSL':
(.text+0x2ff): undefined reference to `ENGINE_load_private_key'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `initialize_SSL':
(.text+0x317): undefined reference to `SSL_use_PrivateKey'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `initialize_SSL':
(.text+0x415): undefined reference to `ERR_put_error'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `initialize_SSL':
(.text+0x41a): undefined reference to `ERR_get_error'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `initialize_SSL':
(.text+0x45e): undefined reference to `SSL_CTX_free'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `initialize_SSL':
(.text+0x5e9): undefined reference to `SSL_check_private_key'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `initialize_SSL':
(.text+0x5f7): undefined reference to `ERR_get_error'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `initialize_SSL':
(.text+0x651): undefined reference to `SSL_CTX_load_verify_locations'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `initialize_SSL':
(.text+0x662): undefined reference to `SSL_CTX_get_cert_store'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `initialize_SSL':
(.text+0x699): undefined reference to `ERR_clear_error'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `initialize_SSL':
(.text+0x6f9): undefined reference to `ERR_get_error'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `initialize_SSL':
(.text+0x74c): undefined reference to `SSL_set_verify'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `initialize_SSL':
(.text+0x765): undefined reference to `SSL_CTX_use_certificate_chain_file'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `initialize_SSL':
(.text+0x773): undefined reference to `ERR_get_error'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `initialize_SSL':
(.text+0x814): undefined reference to `SSL_ctrl'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `initialize_SSL':
(.text+0x8aa): undefined reference to `SSL_use_PrivateKey_file'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `initialize_SSL':
(.text+0x8b8): undefined reference to `ERR_get_error'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `initialize_SSL':
(.text+0x919): undefined reference to `BIO_s_socket'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `initialize_SSL':
(.text+0x9fc): undefined reference to `X509_STORE_load_locations'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `initialize_SSL':
(.text+0xa12): undefined reference to `X509_STORE_set_flags'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `initialize_SSL':
(.text+0xa61): undefined reference to `ERR_get_error'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `initialize_SSL':
(.text+0xaaa): undefined reference to `ENGINE_finish'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `initialize_SSL':
(.text+0xab6): undefined reference to `ENGINE_free'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `initialize_SSL':
(.text+0xb05): undefined reference to `ERR_get_error'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `initialize_SSL':
(.text+0xb2e): undefined reference to `ERR_get_error'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `initialize_SSL':
(.text+0xb98): undefined reference to `ERR_get_error'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `initialize_SSL':
(.text+0xbfd): undefined reference to `ERR_get_error'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `verify_peer_name_matches_certificate_name':
(.text+0xc55): undefined reference to `ASN1_STRING_data'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `verify_peer_name_matches_certificate_name':
(.text+0xc60): undefined reference to `ASN1_STRING_length'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `my_sock_write':
(.text+0xe41): undefined reference to `BIO_clear_flags'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `my_sock_write':
(.text+0xe72): undefined reference to `BIO_set_flags'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `my_sock_read':
(.text+0xea1): undefined reference to `BIO_clear_flags'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `my_sock_read':
(.text+0xed2): undefined reference to `BIO_set_flags'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_read_pending':
(.text+0xf7c): undefined reference to `SSL_pending'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_read':
(.text+0xfda): undefined reference to `ERR_clear_error'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_read':
(.text+0xfed): undefined reference to `SSL_read'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_read':
(.text+0xffe): undefined reference to `SSL_get_error'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_read':
(.text+0x1031): undefined reference to `ERR_get_error'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_write':
(.text+0x1248): undefined reference to `ERR_clear_error'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_write':
(.text+0x125a): undefined reference to `SSL_write'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_write':
(.text+0x126b): undefined reference to `SSL_get_error'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_write':
(.text+0x12a1): undefined reference to `ERR_get_error'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_init':
(.text+0x14e9): undefined reference to `CRYPTO_get_id_callback'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_init':
(.text+0x14f7): undefined reference to `CRYPTO_get_locking_callback'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_init':
(.text+0x1508): undefined reference to `CRYPTO_set_locking_callback'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_init':
(.text+0x1513): undefined reference to `OPENSSL_config'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_init':
(.text+0x1518): undefined reference to `SSL_library_init'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_init':
(.text+0x151d): undefined reference to `SSL_load_error_strings'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_init':
(.text+0x1531): undefined reference to `CRYPTO_num_locks'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_init':
(.text+0x155c): undefined reference to `CRYPTO_num_locks'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_init':
(.text+0x15b6): undefined reference to `CRYPTO_set_id_callback'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_close':
(.text+0x15d8): undefined reference to `SSL_shutdown'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_close':
(.text+0x15e9): undefined reference to `SSL_free'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_close':
(.text+0x160c): undefined reference to `X509_free'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_close':
(.text+0x1628): undefined reference to `ENGINE_finish'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_close':
(.text+0x1634): undefined reference to `ENGINE_free'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_close':
(.text+0x16a1): undefined reference to `CRYPTO_get_locking_callback'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_close':
(.text+0x16b2): undefined reference to `CRYPTO_get_id_callback'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_close':
(.text+0x16c5): undefined reference to `CRYPTO_set_id_callback'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_close':
(.text+0x16ce): undefined reference to `CRYPTO_set_locking_callback'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_open_client':
(.text+0x1716): undefined reference to `ERR_clear_error'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_open_client':
(.text+0x1722): undefined reference to `SSL_connect'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_open_client':
(.text+0x1738): undefined reference to `SSL_get_peer_certificate'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_open_client':
(.text+0x17e3): undefined reference to `SSL_get_error'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_open_client':
(.text+0x17eb): undefined reference to `ERR_get_error'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_open_client':
(.text+0x18ad): undefined reference to `X509_get_ext_d2i'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_open_client':
(.text+0x18c1): undefined reference to `sk_num'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_open_client':
(.text+0x18fc): undefined reference to `sk_value'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_open_client':
(.text+0x195d): undefined reference to `sk_free'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_open_client':
(.text+0x19a1): undefined reference to `ERR_get_error'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_open_client':
(.text+0x1a3c): undefined reference to `sk_free'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_open_client':
(.text+0x1a9d): undefined reference to `sk_free'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_open_client':
(.text+0x1ab0): undefined reference to `X509_get_subject_name'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_open_client':
(.text+0x1ace): undefined reference to `X509_NAME_get_index_by_NID'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_open_client':
(.text+0x1aea): undefined reference to `X509_NAME_get_entry'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_open_client':
(.text+0x1af2): undefined reference to `X509_NAME_ENTRY_get_data'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_open_client':
(.text+0x1bdd): undefined reference to `X509_get_subject_name'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `pgtls_open_client':
(.text+0x1bf5): undefined reference to `X509_NAME_get_index_by_NID'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `PQsslAttribute':
(.text+0x1d53): undefined reference to `SSL_get_version'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `PQsslAttribute':
(.text+0x1d74): undefined reference to `SSL_get_current_cipher'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `PQsslAttribute':
(.text+0x1d81): undefined reference to `SSL_CIPHER_get_bits'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `PQsslAttribute':
(.text+0x1dc4): undefined reference to `SSL_get_current_compression'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `PQsslAttribute':
(.text+0x1dec): undefined reference to `SSL_get_current_cipher'
/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib/libpq.a(fe-secure-openssl.o): In function `PQsslAttribute':
(.text+0x1df4): undefined reference to `SSL_CIPHER_get_name'
collect2: error: ld returned 1 exit status
```

As can be seen from the output, it tries to link in `libpq.a` which contains OpenSSL symbols, but no library in the compilation provides these symbols.

First checking [hackage-packages.nix](https://github.com/NixOS/nixpkgs/blob/4b77d425aa5970f39f0637894075d2df8c1575c8/pkgs/development/haskell-modules/hackage-packages.nix), we have in there:

```
  "postgresql-libpq" = callPackage
    ({ mkDerivation, base, bytestring, postgresql }:
     mkDerivation {
       pname = "postgresql-libpq";
       version = "0.9.3.0";
       sha256 = "510df3e08753e011c108c4d4c6d048a4b67545419eb9eedc3ef23e7758fedb05";
       libraryHaskellDepends = [ base bytestring ];
       librarySystemDepends = [ postgresql ];
       homepage = "http://github.com/lpsmith/postgresql-libpq";
       description = "low-level binding to libpq";
       license = stdenv.lib.licenses.bsd3;
     }) {inherit (pkgs) postgresql;};
```

with notably `librarySystemDepends = [ postgresql ];`.

I thought chainging to `librarySystemDepends = [ postgresql postgresql.lib ];` might fix the issue, but it did not.

The problem here is: 

* If the `postgresql.lib` nixpkgs dependency is used it'll include the `/nix/store/postgresql-*.*.*-lib` directory which contains only a `libpq.a` static archive file, which has no concept of declaring that it depends on `libssl.so`, so if that one is used one has to give `-lssl` manually for linking
* If the `postgresql` nixpkgs dependency is used it'll include the `/nix/store/postgresql-*.*.*/` directory (without trailing `-lib`) which contains only a dynamic `libpq.so` object file, which has the concept of saying that it depends on `libssl.so` (e.g. you can call `ldd libpq.so` and see it)

When both the `postgresql` and `postgresql.lib` nixpkgs dependencies are used, that'll result in the following flags being passed to ghc:

```
-L/nix/store/x59in7b1pd2yr32ad86x6xjj2img6iw5-postgresql-9.5.6/lib
-L/nix/store/nxxjcycjv6bh2gzac1szzy5ri34c4mbj-postgresql-9.5.6-lib/lib
```

The linker (`ld`) as eventually called by GHC (e.g. through `cc`) has the behaviour that if `-lpq` is used, it'll search the `-L` paths in order, and picks the first path that provides _either_ `libpq.so` or `libpq.a`. If some `-L` path contains _both_ then by default it will choose the `.so` version (this can be changed with a flag to `ld`). But this is not the case here, because the first of the two `-L` paths contains only the `.a` so that one gets used and the `-L` paths are searched no further.

This is the reason why my first try to fix it, setting `librarySystemDepends = [ postgresql postgresql.lib ];` for `"postgresql-libpq"` in `haskell-packages.nix` did not fix the problem.

--

I can currently work around the problem by doing the following:

```
  buildDepends = [
    # We need to ensure that `postgresql.lib` is depended on before any other
    # dependency that may (recursively) bring in `postgresql`, because if the
    # lib path of `postgresql` comes first in an `-L` flag path passed to GHC,
    # it will pick up the `libpg.a` file contained in that path, instead of
    # the `libpg.so` file that's in the path provided by `postgresql.lib`.
    pkgs.postgresql.lib
    pkgs.postgresql

    # other system dependencies
```

and at the same time in nixpkgs' `hackage-packages.nix`, in the entry for `postgresql-libpq`, change the dependencies to `librarySystemDepends = [ postgresql.lib postgresql ];` (here, too ensuring that the `.lib` comes first in the list).

This allows me to build and run correctly with both `enableSharedExecutables = false;` and `enableSharedExecutables = true;`; `ldd myexe` will contain the right path to `/nix/store/.../libssl.so`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23454
