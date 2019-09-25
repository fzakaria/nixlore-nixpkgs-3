From: "lambdafu" <lambdafu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rustc has two versions of librand
Date: Wed, 25 Sep 2019 19:41:22 +0000
Message-ID: <69430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69430
X-GitHub-Login: lambdafu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to build a simple hello world example using the rand crate, I get the following error:

```
error[E0464]: multiple matching crates for `rand`
 --> src/main.rs:1:1
  |
1 | extern crate rand;
  | ^^^^^^^^^^^^^^^^^^
  |
  = note: candidates:
          crate `rand`: /nix/store/jhraifz3073g9pxjzxamwv3m2k7lxr75-rustc-1.32.0/lib/rustlib/x86_64-unknown-linux-gnu/lib/librand-ed8b00ec44b9c80d.rlib
          crate `rand`: /nix/store/jhraifz3073g9pxjzxamwv3m2k7lxr75-rustc-1.32.0/lib/rustlib/x86_64-unknown-linux-gnu/lib/librand-e5fd4dcd76ee47ca.rlib

error[E0463]: can't find crate for `rand`
 --> src/main.rs:1:1
  |
1 | extern crate rand;
  | ^^^^^^^^^^^^^^^^^^ can't find crate

error: aborting due to 2 previous errors

Some errors occurred: E0463, E0464.
For more information about an error, try `rustc --explain E0463`.
error: Could not compile `hello`.

To learn more, run the command again with --verbose.
```

This is the program:
```
extern crate rand;

use rand::Rng;

fn main() {
    let mut rng = rand::thread_rng();

    for y in 1..25 {
        for x in 1..80 {
            let n1: u8 = rng.gen_range(0, 2);
            if (n1 == 0) {
                print!("\\");
            } else {
                print!("/");
            }
        }
    print!("\n");
    }
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69430
