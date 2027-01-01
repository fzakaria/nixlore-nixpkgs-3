From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba4: fix build on darwin
Date: Fri, 01 Jan 2027 21:49:41 +0000
Message-ID: <609521.c8291750115@nixpkgs.nixlore.dev>
In-Reply-To: <609521@nixpkgs.nixlore.dev>
References: <609521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609521#issuecomment-8291750115
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 609521`
Commit: `7e184f33e1e49120404900e58223f5ee434f81e3`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- legba

  ✅ 12 packages built:

- enum4linux
- enum4linux-ng
- php83Extensions.smbclient
- php84Extensions.smbclient
- phpExtensions.smbclient (php85Extensions.smbclient)
- python314Packages.pysmbc
- python315Packages.pysmbc
- qemu_full
- quickemu
- samba (samba4)
- sambaFull (samba4Full)
- thc-hydra

---

legba
<pre>              Authentication
              AuthenticationSaslContinue
              AuthenticationSaslFinal
              BackendKeyData
              CommandComplete
              CopyData&lt;sqlx_core::bytes::Bytes&gt;
              CopyDone
            and 10 others
    = note: this error might have been caused by changes to Rust&#x27;s type-inference algorithm (see issue #148922 &lt;https://github.com/rust-lang/rust/issues/148922&gt; for more information)
    = help: you might have intended to use the type `()` here instead
note: required by a bound in `PgStream::recv_expect`
   --&gt; /nix/var/nix/builds/nix-7357-3059877822/legba-0.11.0-vendor/source-registry-0/sqlx-postgres-0.7.4/src/connection/stream.rs:68:45
    |
 41 | impl PgStream {
...
 68 |     pub(crate) async fn recv_expect&lt;&#x27;de, T: Decode&lt;&#x27;de&gt;&gt;(
    |                                             ^^^^^^^^^^^ required by this bound in `PgStream::recv_expect`

For more information about this error, try `rustc --explain E0277`.
error: could not compile `sqlx-postgres` (lib) due to 15 previous errors</pre>
