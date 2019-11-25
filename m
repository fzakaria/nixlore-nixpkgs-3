From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dont use nogroup for networkd, resolved and timesyncd
Date: Mon, 25 Nov 2019 00:21:41 +0000
Message-ID: <74084.r321999867@nixpkgs.nixlore.dev>
In-Reply-To: <74084@nixpkgs.nixlore.dev>
References: <74084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74084#pullrequestreview-321999867
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@WilliButz can we update `nixos/tests/systemd-networkd-wireguard.nix` to restrict permissions of the `PrivateKeyFile` used there to that specific user?

We could use `systemd.tmpfiles.rules` with Type `f` to create the keyfile somewhere outside the nix store with restricted permissions.

That way, the nixos vm test should catch the current bug this PR would fix.
