From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba4: fix build on darwin
Date: Wed, 30 Dec 2026 18:55:30 +0000
Message-ID: <609521.c8231348791@nixpkgs.nixlore.dev>
In-Reply-To: <609521@nixpkgs.nixlore.dev>
References: <609521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609521#issuecomment-8231348791
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230185530.OaqaO58JXzwkcYnA5oesSNx-IMrA-__yd7VL0ucx5Wk@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 609521`
Commit: `c591cb7928a38366fa1964b3c48993828f8b8a8a`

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
<pre>    = help: you might have intended to use the type `()` here instead
note: required by a bound in `PgStream::recv_expect`
   --&gt; /nix/var/nix/builds/nix-59673-315829235/legba-0.11.0-vendor/source-registry-0/sqlx-postgres-0.7.4/src/connection/stream.rs:68:45
    |
 41 | impl PgStream {
...
 68 |     pub(crate) async fn recv_expect&lt;&#x27;de, T: Decode&lt;&#x27;de&gt;&gt;(
    |                                             ^^^^^^^^^^^ required by this bound in `PgStream::recv_expect`

   Compiling ssh-cipher v0.2.0
   Compiling paho-mqtt-sys v0.10.3
   Compiling asn1-rs v0.6.2
   Compiling bcrypt-pbkdf v0.10.0
   Compiling proc-macro-crate v0.1.5
   Compiling rustls-webpki v0.101.7
   Compiling sct v0.7.1
   Compiling ed25519-dalek v2.1.1
For more information about this error, try `rustc --explain E0277`.
error: could not compile `sqlx-postgres` (lib) due to 15 previous errors
warning: build failed, waiting for other jobs to finish...</pre>
