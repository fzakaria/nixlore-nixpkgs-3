From: "atanasi" <atanasi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Building OpenJDK fails when using non-standard store directory
Date: Tue, 25 Nov 2014 20:01:26 +0000
Message-ID: <5127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5127
X-GitHub-Login: atanasi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building OpenJDK fails if the store directory is different to /nix/store.
That is because the builder needs a bootstrap compiler (openjdk-bootstrap, currently http://tarballs.nixos.org/openjdk-bootstrap-x86_64-linux-2012-08-24.tar.xz), which is not relocatable to a different store directory. In particular, the binaries refer to the dynamic linker within /nix/store, and if the linker is not found there, the binaries are not executable, and the building of OpenJDK fails accordingly.
I suggest that building of nixpkgs should always be automatically tested with a non-standard store directory.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5127
