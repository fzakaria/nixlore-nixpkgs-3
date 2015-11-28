From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] dmd: Adding gcc runtime dependency
Date: Sat, 28 Nov 2015 17:45:13 +0000
Message-ID: <11327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11327
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding gcc runtime dependency because dmd uses the linker of gcc on linux.
If no gcc-wrapper is installed in the current profile and one tries to compile a simple Hello World Program via 'dmd hello.d' the compilation succeeds but the linking fails with:

gcc: No such file or directory
--- errorlevel 255

This is because dmd uses the gcc linker.
I tested using 'nix-env -f . -iA dmd' on my branch based on release-15.09. I am not sure how to best push changes to master. My installed system version is release-15.09 and I don't want to build additional packages.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11327
base-commit: 15dfd9b2994bc84351f6217fb79608ddcbfd6a60
