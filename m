From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_testing_bcachefs,bcachefs-tools: 20190209
Date: Sun, 10 Feb 2019 14:57:54 +0000
Message-ID: <55499.c462139470@nixpkgs.nixlore.dev>
In-Reply-To: <55499@nixpkgs.nixlore.dev>
References: <55499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55499#issuecomment-462139470
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works fine on my setup. Though on my boot sequence getting several errors on mount.

Confirmed that the 2019-02-19 is producing the errors, running `bcachefs fsck` doesn't fix any of them (although it says it does - it comes back on mount or rerun of `bcachefs fsck`). Downgrading to 2019-01-23 and running `bcachefs fsck` resolves it (or at least there are no more mount errors).

```
Feb 10 10:29:59 nixos kernel: bcachefs (dm-0): dev 0 has wrong buckets[btree]: got 3620, should be 3314, fixing
Feb 10 10:29:59 nixos kernel: bcachefs (dm-0): dev 0 has wrong buckets[data]: got 82158, should be 81801, fixing
Feb 10 10:29:59 nixos kernel: bcachefs (dm-0): dev 0 has wrong sectors[btree]: got 2146816, should be 1966592, fixing
Feb 10 10:29:59 nixos kernel: bcachefs (dm-0): dev 0 has wrong sectors[data]: got 56092088, should be 55964392, fixing
Feb 10 10:29:59 nixos kernel: bcachefs (dm-0): dev 0 has wrong sectors_fragmented: got 28037704, should be 27799832, fixing
```
