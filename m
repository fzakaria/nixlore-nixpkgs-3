From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Rust 1.20.0
Date: Thu, 12 Oct 2017 19:41:18 +0000
Message-ID: <30088.c336244353@nixpkgs.nixlore.dev>
In-Reply-To: <30088@nixpkgs.nixlore.dev>
References: <30088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30088#issuecomment-336244353
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we should prevent cargoDeps256 breakages in future otherwise we need to maintain our own cargo-local-registry.

I did add a patch to cargo-local-registry to make it's output reproducable. I might have missed something but Alex was very receptive to these changes so it shouldn't be difficult to get more fixes in. I added tests for a bunch of cases so it should be stable into the future.

> bad news, the cargofetch is not reproducible, there are still some variations in the hash output

Are you referring to the `cargo fetch` subcommand? That's weird, because in my testing it was working, or at least I didn't manage to trigger any flakey condition. Is there a way to stabalize it after the fact, or should we try to push a change upstream?
