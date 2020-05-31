From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc has two versions of librand
Date: Sun, 31 May 2020 20:20:28 +0000
Message-ID: <69430.c636523626@nixpkgs.nixlore.dev>
In-Reply-To: <69430@nixpkgs.nixlore.dev>
References: <69430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69430#issuecomment-636523626
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me with the below transcript, on 20.03. Seeing as there's been no news from @lambdafu for ~8 months on this matter, let's close. If someone can reproduce the issue, feel free to reopen here or open a new issue with a failing transcript!
```
 ~  cd /tmp                                                                                      ~
 /tmp  cargo init foobar                                                                      /tmp
     Created binary (application) package
 /tmp  cd foobar                                                                              /tmp
 /tmp/foobar   master  cat - > src/main.rs                                           /tmp/foobar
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
 /tmp/foobar   master  cat Cargo.toml                                                /tmp/foobar
[package]
name = "foobar"
version = "0.1.0"
authors = ["Léo Gaspard <leo@gaspard.io>"]
edition = "2018"

# See more keys and their definitions at https://doc.rust-lang.org/cargo/reference/manifest.html

[dependencies]
 /tmp/foobar   master  cat - >> Cargo.toml                                           /tmp/foobar
rand = "*"
 /tmp/foobar   master  cargo build                                                   /tmp/foobar
    Updating crates.io index
   Compiling libc v0.2.71
   Compiling getrandom v0.1.14
   Compiling cfg-if v0.1.10
   Compiling ppv-lite86 v0.2.8
   Compiling rand_core v0.5.1
   Compiling rand_chacha v0.2.2
   Compiling rand v0.7.3
   Compiling foobar v0.1.0 (/tmp/foobar)
warning: unnecessary parentheses around `if` condition
  --> src/main.rs:11:16
   |
11 |             if (n1 == 0) {
   |                ^^^^^^^^^ help: remove these parentheses
   |
   = note: `#[warn(unused_parens)]` on by default

warning: unused variable: `y`
 --> src/main.rs:8:9
  |
8 |     for y in 1..25 {
  |         ^ help: consider prefixing with an underscore: `_y`
  |
  = note: `#[warn(unused_variables)]` on by default

warning: unused variable: `x`
 --> src/main.rs:9:13
  |
9 |         for x in 1..80 {
  |             ^ help: consider prefixing with an underscore: `_x`

    Finished dev [unoptimized + debuginfo] target(s) in 18.89s
```
