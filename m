From: "dnaq" <dnaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildRustCrate: erroneously builds binary as library
Date: Thu, 04 Jul 2019 19:17:28 +0000
Message-ID: <64313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64313
X-GitHub-Login: dnaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A binary crate that contains a source file that has the same name as the crate itself will erroneously be built as a library, even though it contains a main.rs. If that source file has dependencies on the actual crate the build will fail.
```bash
cargo new --bin foo
cat > src/main.rs << EOF
mod foo;
mod bar;
fn main() { }
EOF

cat > src/foo.rs << EOF
use bar::*;
EOF

touch src/bar.rs

cargo generate-nixfile --standalone --src ./.
nix-build Cargo.nix -A foo
Building src/foo.rs (foo)
Running rustc --crate-name foo src/foo.rs --crate-type lib -C opt-level=3 -C codegen-units=8 --edition 2018 -C metadata=cb022a3647 -C extra-filename=-cb022a3647 --out-dir target/lib --emit=dep-info,link -L dependency=target/deps --cap-lints allow --color always
error[E0432]: unresolved import `bar`
 --> src/foo.rs:1:5
  |
1 | use bar::*;
  |     ^^^ use of undeclared type or module `bar`

error: aborting due to previous error
```
The following lines seem to be the issue, and commenting them out makes the build work, however I'm not sure if that would break anything else.

https://github.com/NixOS/nixpkgs/blob/c3cc7034e2562b110cd12192e0f390ad25cb5dbe/pkgs/build-support/rust/build-rust-crate/build-crate.nix#L88-L89

@P-E-Meunier would you like to take a look at this

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64313
