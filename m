From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Question: Can rustc use `llvm_latest` instead of `llvm9`?
Date: Thu, 14 May 2020 22:05:20 +0000
Message-ID: <87847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87847
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm hunting down usages of multiple versions of the same library in the packages that I use. So for example, a week ago or so, I discovered that `frei0r`, is built with opencv2 while the latest opencv4 is also supported. Unfortunately, this pattern is a bit common in Nixpkgs (Ahm Python) and the downside of it is that it can increase closure size if you have certain packages installed at the same time. For example, `frei0r` is a dependency of `ffmpeg`, and `opencv4` is a dependency of some `gst-plugins`. This means that if you have them both installed, you get two different `opencv` derivations in your store but it doesn't have to be that way.

After reaching for [feedback on discourse](https://discourse.nixos.org/t/nixpkgs-policy-regarding-libraries-available-in-multiple-versions/7026) I learned that our policy regarding this should be to make `libfoo` point to the latest `libfoo`, and not to `libfoo2` if there's e.g a `libfoo3` available.

I've had a successful "sprint PR" for making `opencv` point to the latest version at https://github.com/NixOS/nixpkgs/pull/86808 and I tested that all of the dependent packages were still building with the newer opencv.

"Renaming" `llvm` to point to `llvm_latest` cannot be covered in a single PR like with opencv, so I'm hunting down packages 1 by 1. The biggest bite is for `rustc`:

https://github.com/NixOS/nixpkgs/blob/39b92f6e45534658b49e79c78154df6333af8472/pkgs/development/compilers/rust/rustc.nix#L3

I hope it's OK to ask here the maintainers - @madjar, @cstrahan, @globin, @Havvy : Is there a particular reason that you chose to use `llvm_9` and not `llvm_latest`? It seems upstram doesn't have any constraint on that, according to: https://rustc-dev-guide.rust-lang.org/building/suggested.html#building-with-system-llvm

And, it seems that even `@rust-lang`'s fork of llvm is also updated against the current latest llvm which is 10 according to: https://github.com/rust-lang/llvm-project/tree/rustc/10.0-2020-05-05

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87847
