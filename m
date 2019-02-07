From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Merging options after #54637
Date: Thu, 07 Feb 2019 15:02:22 +0000
Message-ID: <55394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55394
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

27982b408e465554b8831f492362bc87ed0ec02a (by @danbst) has broken (at least) the config of @grahamc and myself, by removing the `options` argument to `mkOption`. While I noticed it was marked obsolete, I don't know any alternative ways to merge options into a submodule option.

I don't know if the argument was removed because it was itself deemed bad, because nothing but `optionSet` used it, or because there's a better alternative.

We used this to add options to e.g. `users.users` [like this](https://github.com/grahamc/nixos-config/blob/7b34cbea59b78a3b61e7a955b874ca414f182bd9/packages/symlinks/service.nix#L25-L33).

Is there still a way to merge options into a submodule (to define the `users.users.foo.bar` option outside of nixpkgs)?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55394
