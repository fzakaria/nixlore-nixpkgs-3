From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Quite a few packages have unnecessarily large runtime closures due to persisted build config
Date: Thu, 22 Jan 2015 02:38:47 +0000
Message-ID: <5895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5895
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example, perl, on my Mac OS system, keeps a `lib/perl5/5.20.1/darwin-2level/Config_heavy.pl` and `Config.pl` that refers to all sorts of unnecessary stuff, like the path to the `clang` that built it. This means that the closure for nix (which depends on perl modules, which depend on perl) balloons from fairly small to include clang, llvm, and other stuff stemming from those. 

I've noticed it in several other packages like gmp, curl, and probably others. Can we devise a clever/principled mechanism to kill these spurious references? I thought of nuking all references in that perl directory, but there's plenty of other meaningful stuff in there.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5895
