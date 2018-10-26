From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Carnix: 0.7.2 -> 0.8.10
Date: Fri, 26 Oct 2018 15:03:19 +0000
Message-ID: <40587.c433438944@nixpkgs.nixlore.dev>
In-Reply-To: <40587@nixpkgs.nixlore.dev>
References: <40587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40587#issuecomment-433438944
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How very odd, I'm on https://github.com/NixOS/nixpkgs/pull/40587/commits/08d8ff07f1db8532e733017abc2f5c5fb2e32dba and I'm getting  `can't find crate` errors:
```
$ nix-shell -p carnix cargo -I nixpkgs=/home/stewart/dev/fractalide/nixpkgs
...
error: extern location for linked_hash_map does not exist: /nix/store/acpkp8m08szmc018a1x4k5d77rz3pr8y-rust_linked-hash-map-0.4.2/lib/liblinked_hash_map-30c6cccf41.so

error[E0463]: can't find crate for `linked_hash_map`
  --> src/lib.rs:40:1
   |
40 | extern crate linked_hash_map;
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ can't find crate

error: aborting due to 2 previous errors

For more information about this error, try `rustc --explain E0463`.
error: extern location for either does not exist: /nix/store/dimshwfs3cdbv45p6dgyfp8v0yrkd85b-rust_either-1.5.0/lib/libeither-6ff867d1be.so

error[E0463]: can't find crate for `either`
  --> src/lib.rs:27:1
   |
27 | extern crate either;
   | ^^^^^^^^^^^^^^^^^^^^ can't find crate

error: aborting due to 2 previous errors
```
