From: "ljli" <ljli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rustup: patch and update
Date: Sun, 29 Oct 2017 20:58:22 +0000
Message-ID: <30941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30941
X-GitHub-Login: ljli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can't run executables without setting the right interpreter on NixOS. That renders rustup pretty useless out of the box. The previous solution was to patch rustup to execute binaries by invoking the dynamic linker  with the binary as an argument. That works but confuses rustc/cargo which use /proc/self/exe to lookup the standard library path (#25863). The new patch causes rustup to patch the right dynamic loader directly into the binaries after downloading them via patchelf.
Other than that I've updated to the current git HEAD which was necessary to work around #30742.
I've tested this with nightly, beta and stable toolchains, rebased on top of master from a few days ago.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30941
base-commit: af65f13e6803a97373cc3e749f64a77a83aa6d7f
