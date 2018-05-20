From: "jD91mZM2" <jD91mZM2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustc: 1.25.0 -> 1.26.2
Date: Sun, 20 May 2018 11:18:29 +0000
Message-ID: <40356.c390473734@nixpkgs.nixlore.dev>
In-Reply-To: <40356@nixpkgs.nixlore.dev>
References: <40356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40356#issuecomment-390473734
X-GitHub-Login: jD91mZM2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exactly the same snippet but formatted:
```Rust
#![feature(stdsimd, mmx_target_feature)]
#![cfg_attr(not(dox), no_std)]

#[cfg(not(dox))]
extern crate std as real_std;

#[cfg(not(dox))]
#[macro_use]
extern crate stdsimd as std;

#[cfg(target_arch = "x86")]    use std::arch::x86::*;
#[cfg(target_arch = "x86_64")] use std::arch::x86_64::*;

fn main() {
    #[target_feature(enable = "mmx")]
    unsafe fn foo() {
        let all_bytes_zero = _mm_setzero_si64();
        let all_bytes_one = _mm_set1_pi8(1);
        let two_i32 = _mm_set_pi32(1, 2);
    }

    if is_x86_feature_detected!("mmx") {
        unsafe { foo() }
    }
}
```
