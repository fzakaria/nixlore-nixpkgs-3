From: "gilescope" <gilescope@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pijul not building on unstable
Date: Mon, 03 Feb 2020 08:50:25 +0000
Message-ID: <79150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79150
X-GitHub-Login: gilescope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Seems a compile error in a cargo dependency: 
```
   Compiling thrussh v0.20.7
error[E0382]: assign to part of moved value: `newkeys`
   --> /build/pijul-0.12.0-vendor/thrussh/src/client/connection.rs:550:13
    |
539 |             let mut newkeys = kexdhdone.compute_keys(
    |                 ----------- move occurs because `newkeys` has type `session::NewKeys`, which does not implement the `Copy` trait
...
549 |             session.0.kex = Some(Kex::NewKeys(newkeys));
    |                                               ------- value moved here
550 |             newkeys.sent = true;
    |             ^^^^^^^^^^^^^^^^^^^ value partially assigned here after move

```
**To Reproduce**
Steps to reproduce the behavior:
add package pijul to home-manager.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79150
