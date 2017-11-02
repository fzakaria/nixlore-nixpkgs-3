From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/48] Run `cargo build` again after adding dependencies
Date: Thu, 02 Nov 2017 20:08:04 +0000
Message-ID: <31150.patch.d0a68fff6523@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150/commits/d0a68fff6523dd0c35d36fe85bad9e9d13ffe071
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/rust.md | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/rust.md b/doc/languages-frameworks/rust.md
index 7571377e089e..3f9e79829b8d 100644
--- a/doc/languages-frameworks/rust.md
+++ b/doc/languages-frameworks/rust.md
@@ -99,7 +99,9 @@ rec {
 In particular, note that the argument given as `--src` is copied
 verbatim to the source.  If we look at a more complicated
 dependencies, for instance by adding a single line `libc="*"` to our
-`Cargo.toml`, we get the following `hello.nix`:
+`Cargo.toml`, we first need to run `cargo build` to update the
+`Cargo.lock`. Then, `carnix` needs to be run again, and produces the
+following nix file:
 
 ```
 with import <nixpkgs> {};
