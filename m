From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make `fetch*` source derivation names (optionally) more descriptive and homogenize them across fetchers
Date: Fri, 01 Mar 2024 13:50:29 +0000
Message-ID: <49862.c1973241334@nixpkgs.nixlore.dev>
In-Reply-To: <49862@nixpkgs.nixlore.dev>
References: <49862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49862#issuecomment-1973241334
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so, with https://github.com/NixOS/nixpkgs/pull/245388, https://github.com/NixOS/nixpkgs/pull/247977, https://github.com/NixOS/nixpkgs/pull/248528, and https://github.com/NixOS/nixpkgs/pull/248683 merged this became mostly trivial now.

So, I remade this a bit to use Nixpkgs' `config` exclusively (without the need for `lib.config`).
Also, now it uses `*-source` by default for all `fetch*` types, even `fetchgit`, as @infinisil and @edolstra wanted above.

I still think this default is unhelpful for anyone but Hydra (see the description for the new `config.nameSourcesPrettily` option as to why), but having this mostly-noop merged seems preferable to more arguing.

(@GrahamcOfBorg fails with unrelated error :( somebody broke the global reference to `llvmPackages.mlir` on staging it seems.)
