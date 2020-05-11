From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_build-bazel-package:_switch_hash_mode_to_?= =?utf-8?q?=E2=80=9Cflat=E2=80=9D?=
Date: Mon, 11 May 2020 18:13:51 +0000
Message-ID: <87314.c626867912@nixpkgs.nixlore.dev>
In-Reply-To: <87314@nixpkgs.nixlore.dev>
References: <87314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87314#issuecomment-626867912
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note you'll have to manually trigger the builds for the derivations that use `buildBazelPackage` to make sure they all build correctly.

Yes - this is an annoying part of Nix's caching mechanism. I think we can do something to make this better by validating the hash afterwards. Something similar is done in buildRustPackage:

https://github.com/NixOS/nixpkgs/blob/4d66a37dd5c76996f8068b84ff4c32e75bb81cc8/pkgs/build-support/rust/default.nix#L105-L142
