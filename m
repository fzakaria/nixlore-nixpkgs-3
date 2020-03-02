From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] connman: 1.37 -> 1.38
Date: Mon, 02 Mar 2020 13:09:30 +0000
Message-ID: <80812.c593393312@nixpkgs.nixlore.dev>
In-Reply-To: <80812@nixpkgs.nixlore.dev>
References: <80812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80812#issuecomment-593393312
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that all options that just translate to a `--enable/disable-*` configure flag, without additional logic like setting `buildInputs`, can be removed. It's not worth the added complexity, the user can always override `configureFlags`.

Here's how it [should be done](https://github.com/erikarvstedt/nixpkgs/commit/1860c678353d1a9d9706bff7581abcb4a5cc0944). I've also added these fixes:
- moved runtime deps to `buildInputs`
- removed use of `lowPrio`

What's left to be done: 
- I can't judge if the profiles `connmanFull` and `connmanMinimal` and all of the added package options are sensible. This needs feedback from other connman users.
- The [AUR build](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=connman-git) supports these optional runtime dependencies: `bluez`, `wpa_supplicant`, `iwd`. Maybe we should provide these, too.
Although we enable `iwd`, we don't have `iwd` in `buildInputs`. Is that correct?
