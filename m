From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rust update to 1.12.0
Date: Mon, 10 Oct 2016 15:58:09 +0000
Message-ID: <19428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19428
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Updating the Rust derivation to 1.12.0 is a pain for me :D
I tried but got stuck after updating versions and hashes with the following

```
src/libcore/lib.rs:87:1: 87:24 error: #[feature] may not be used on the stable release channel
src/libcore/lib.rs:87 #![feature(staged_api)]
                      ^~~~~~~~~~~~~~~~~~~~~~~
src/libcore/lib.rs:88:1: 88:30 error: #[feature] may not be used on the stable release channel
src/libcore/lib.rs:88 #![feature(unboxed_closures)]
                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/libcore/lib.rs:89:1: 89:27 error: #[feature] may not be used on the stable release channel
src/libcore/lib.rs:89 #![feature(question_mark)]
```

I was going to try out Rust and figured I could easily update to the latest stable release and use that then, but that did not work out :D

I have no idea what is going on here, I am pulling 1.12.0, which is stable, why would it try to use features that are not allowed?

@the-kenny @Ericson2314 @dvc94ch seem to be some of the people that know Rust :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19428
