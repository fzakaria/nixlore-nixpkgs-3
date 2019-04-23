From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardened: option to use hardened-malloc systemwide
Date: Tue, 23 Apr 2019 22:37:47 +0000
Message-ID: <59955.c486000039@nixpkgs.nixlore.dev>
In-Reply-To: <59955@nixpkgs.nixlore.dev>
References: <59955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59955#issuecomment-486000039
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it's pretty awful ...

Besides wrappers, another alternative is to use `/etc/ld-nix.so.preload` but that is last in the preload order.

I feel like it should be possible to patch `ld.so` somehow specifically to support mandatory overrides for things like hardened allocators but that seems like a more ambitious undertaking & not sure if enough people care about this to make it worth it.

I'll probably polish the malloc module & submit a PR for it soonish.
