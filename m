From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk: search immodules.cache in $NIX_PROFILE
Date: Sun, 08 May 2016 01:02:49 +0000
Message-ID: <14568.c217681319@nixpkgs.nixlore.dev>
In-Reply-To: <14568@nixpkgs.nixlore.dev>
References: <14568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14568#issuecomment-217681319
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sorpaas After applying the patch did you rebuild your configuration with `nixos-rebuild switch -I nixpkgs=path/to/the/patched/nixpkgs`?

This commit is quite heavy as it will trigger the source build of `gtk2` and `gtk3` and all their reverse dependencies, thing that can keep the cpu busy many hours on a normal machine.
So in my opinion, it is better to wait it to reach a channel so we can use the binary cache.

In the mean time, if you want to use fcitx you can:
- revert a91161a
- use xim like you proposed in #15254
- use a version of nixpkgs anterior to a91161a

All of these should be quite cheap and trigger only a few rebuilds.

Sorry for the inconvenience, I will update and close #14019 as soon as I see this commit reaching the unstable channel.
