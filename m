From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchcargo: use flat tar.gz file for vendored src instead of recursive hash dir
Date: Mon, 17 Feb 2020 15:33:36 +0000
Message-ID: <78501.c587047989@nixpkgs.nixlore.dev>
In-Reply-To: <78501@nixpkgs.nixlore.dev>
References: <78501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78501#issuecomment-587047989
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So while updating my systems I ran into a hash mismatch for a third party derivation for [shelfie](https://github.com/petabyteboy/shelfie/blob/master/default.nix).

The errors were very confusing to me. First I got this:

```
hash mismatch in fixed-output derivation '/nix/store/6kn0lgbb42pa51i2p41aqhdpb3klz07n-shelfie-0.1.0-vendor.tar.gz':
  wanted: sha256:06nhwxyv2x78gdky5lz9raipx6z764n9ffqwq30x4mfxbsbdwf2x
  got:    sha256:0085z26g6j80nf0zbwqxnbcqyjhxzknvb5wy21fmrrmy4ldrp4fl
```

So I changed the hash and rebuilt the system, which gave me this error:

```
builder for '/nix/store/kaxfdgqak5y8hmc3q314x53cs8hgbwy4-shelfie-0.1.0.drv' failed with exit code 1; last 10 log lines:

  ERROR: cargoSha256 is out of date

  Cargo.lock is not the same in shelfie-0.1.0-vendor.tar.gz

  To fix the issue:
  1. Use "1111111111111111111111111111111111111111111111111111" as the cargoSha256 value
  2. Build the derivation and wait it to fail with a hash mismatch
  3. Copy the 'got: sha256:' value back into the cargoSha256 field
```

But fixing the hash is literally what I just did.
What is going on here?

Edit:
So I followed the instructions again step-by-step and used nix-build instead of nix build this time, and go the following additional output:

```
building '/nix/store/kaxfdgqak5y8hmc3q314x53cs8hgbwy4-shelfie-0.1.0.drv'...
unpacking sources
unpacking source archive /nix/store/1cmnijialk8md0gphmnaihpgmzlrrayc-n8wf2dci0psz9q2j0n2phsf9ak1d23q2-source
source root is n8wf2dci0psz9q2j0n2phsf9ak1d23q2-source
unpacking source archive /nix/store/6kn0lgbb42pa51i2p41aqhdpb3klz07n-shelfie-0.1.0-vendor.tar.gz
diff: source/Cargo.lock: No such file or directory

ERROR: cargoSha256 is out of date

Cargo.lock is not the same in shelfie-0.1.0-vendor.tar.gz

To fix the issue:
1. Use "1111111111111111111111111111111111111111111111111111" as the cargoSha256 value
2. Build the derivation and wait it to fail with a hash mismatch
3. Copy the 'got: sha256:' value back into the cargoSha256 field

builder for '/nix/store/kaxfdgqak5y8hmc3q314x53cs8hgbwy4-shelfie-0.1.0.drv' failed with exit code 1
```

What could cause `source/Cargo.lock` to be missing?
