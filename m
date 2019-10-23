From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network: remove 99-main.network
Date: Wed, 23 Oct 2019 11:14:54 +0000
Message-ID: <71790.c545393994@nixpkgs.nixlore.dev>
In-Reply-To: <71790@nixpkgs.nixlore.dev>
References: <71790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71790#issuecomment-545393994
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure about the state of `tests.networking.networkd`.

ofborg status suggests it passed on aarch64 (but no logs available, so this might be a bug).

It didn't even start on x86_64-linux, so I tried building it locall.

It seems the `virtual` test fails when trying to run `systemctl stop network-addresses-tap0` (which makes sense, because that unit only exists in scripted, right?).

I don't believe this PR broke it, but it was already broken before, at least it broke here while building locally.

cc @fpletz @grahamc
