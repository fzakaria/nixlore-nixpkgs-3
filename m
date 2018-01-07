From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: binfmt_misc support for cross compiling
Date: Sun, 07 Jan 2018 04:32:44 +0000
Message-ID: <33553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33553
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have been reading through the recent work on improving cross compiling, and one of the problems I have seen mentioned (and I have run into myself) is that many packages try to run binaries built for the host system, particularly while running tests. This means that most packages written in compiled languages need to have their tests disabled when cross compiling.

One possible solution to this is to use binfmt_misc and qemu to run binaries built for the host system. This would allow many tests to be run while cross compiling, and would require less work from package maintainers.

In NixOS, one can create a file in `/etc/binfmt.d` which will cause systemd to register a binfmt handler. This allowed my to build and test a few packages for aarch64, but it fails when sandboxing is enabled (because Nix does not add qemu to the sandbox). For this setup to be feasible, stdenv would have to include qemu while cross compiling, and there would have to be an automatic way of configuring binfmt.

I have not seen this solution discussed anywhere (though I may have missed it), so I wanted to know what others thought of this idea.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33553
