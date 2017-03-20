From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to build with clang 4.0?
Date: Mon, 20 Mar 2017 09:03:26 +0000
Message-ID: <24115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24115
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a program with a [default.nix](https://github.com/raptorjit/raptorjit/blob/master/default.nix) that builds using the `clang` C compiler. I would like to pin this to always use a specific version of `clang` (4.0 for now but subject to change). Can somebody tell me how to do this please?

Just now I am using `import <nixpkgs>` to get `clangStdenv` but the problem is that this builds with clang 3.8 on my NixOS machine and clang 3.9 on Travis-CI but I want clang 4.0 on both.

Relatedly: I would also like to ensure that clang and other build dependencies are available from a binary cache. Can somebody tell me how to do that too please? (I have a Hydra instance at my disposal if that helps.)

See also https://github.com/raptorjit/raptorjit/pull/50#issuecomment-287704071 where I have a CI job failing due to nixpkgs mismatch between developer machine and CI machine.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24115
