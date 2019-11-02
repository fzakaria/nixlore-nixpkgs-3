From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust compiler does not build on Raspbian Linux (Raspberry Pi 4)
Date: Sat, 02 Nov 2019 14:24:40 +0000
Message-ID: <72473.c549048395@nixpkgs.nixlore.dev>
In-Reply-To: <72473@nixpkgs.nixlore.dev>
References: <72473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72473#issuecomment-549048395
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> armv7l is a Debianism that we've adopted. But "armv7" and "armv7l" are identical so it shouldn't be an issue. Rust should pick this up from LLVM which recognizes both.
> 
> Adding another check here should fix the issue:
> 
> https://github.com/matthewbauer/nixpkgs/blob/static-nix/pkgs/build-support/rust/build-rust-crate/build-crate.nix#L20

I tried building with this change and it still failed with the same error message (while building the same package):
```patch
diff --git a/pkgs/build-support/rust/build-rust-crate/build-crate.nix b/pkgs/build-support/rust/build-rust-crate/build-crate.nix
index e0a52e62561..b3e59bde767 100644
--- a/pkgs/build-support/rust/build-rust-crate/build-crate.nix
+++ b/pkgs/build-support/rust/build-rust-crate/build-crate.nix
@@ -17,7 +17,7 @@
     # Some platforms have different names for rustc.
     rustPlatform =
       with stdenv.hostPlatform.parsed;
-      let cpu_ = if cpu.name == "armv7a" then "armv7"
+      let cpu_ = if cpu.name == "armv7a" || cpu.name == "armv7l" then "armv7"
                  else cpu.name;
           vendor_ = vendor.name;
           kernel_ = kernel.name;

```

I had to change `--target` parameters in other places too (see PR #72480).
