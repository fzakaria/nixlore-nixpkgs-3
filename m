From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix pidgin-with-plugins derivation
Date: Mon, 17 Nov 2014 06:35:22 +0000
Message-ID: <5009.c63265435@nixpkgs.nixlore.dev>
In-Reply-To: <5009@nixpkgs.nixlore.dev>
References: <5009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5009#issuecomment-63265435
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good morning.

The build is ok.

And here is the wrapper result:

``` sh
#! /nix/store/kly624h55gf91frdhn8fjzi6xricgkzk-bash-4.2-p53/bin/bash -e
export PURPLE_PLUGIN_PATH=$PURPLE_PLUGIN_PATH${PURPLE_PLUGIN_PATH:+:}/nix/store/3qq3awk0wnj127z75pf274z6yk6677k0-pidgin-with-plugins-2.10.10/lib/purple-2
export PURPLE_PLUGIN_PATH=$PURPLE_PLUGIN_PATH${PURPLE_PLUGIN_PATH:+:}/nix/store/3qq3awk0wnj127z75pf274z6yk6677k0-pidgin-with-plugins-2.10.10/lib/pidgin
exec /nix/store/3qq3awk0wnj127z75pf274z6yk6677k0-pidgin-with-plugins-2.10.10/bin/.pidgin-wrapped "${extraFlagsArray[@]}" "$@"
```

It will do the lookup inside the `purple-2` lib (was `purple-2.10.10`)

Starting the pidgin inside the result link works and the plugin appears (which it did not before).

Cheers,
