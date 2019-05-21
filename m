From: "dongcarl" <dongcarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bitcoind: add bitcoind service
Date: Tue, 21 May 2019 19:16:47 +0000
Message-ID: <50618.c494521808@nixpkgs.nixlore.dev>
In-Reply-To: <50618@nixpkgs.nixlore.dev>
References: <50618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50618#issuecomment-494521808
X-GitHub-Login: dongcarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil Thanks for your review!

> This shouldn't be needed if the service doesn't fork?

Done!

> [#50618 (comment)](https://github.com/NixOS/nixpkgs/pull/50618#discussion_r280042083) , In particular you shouldn't need a static uid/gid at all, see [#60732 (comment)](https://github.com/NixOS/nixpkgs/issues/60732#issuecomment-488829636).

Ended up not setting a uid/gid, which makes them `null` and NixOS will pick one for me (neat!).

> Using `literalExample`, [NixOS/nixpkgs/pull/50618/files#r284444067](https://github.com/NixOS/nixpkgs/pull/50618/files#r284444067)

Done!

> Adding a `configFile` option, [#50618 (comment)](https://github.com/NixOS/nixpkgs/pull/50618#discussion_r284444978)

Done!

> `StateDirectory` should only do something for `dataDir = "/var/lib/bitcoind"`, so you should either turn this off completely and handle permissions yourself for arbitrary `dataDir` (via `systemd.tmpfiles` preferably instead of this `preStart` script), or alternatively, don't provide a `dataDir` option at all, and make it not configurable, then it makes sense to use `StateDirectory` (without setting permissions in `preStart` either).

Ended up removing `StateDirectory` completely. Bitcoin's datadir is 200GB+, so I want to make it configurable in case people want to mount their larger disk somewhere else. `systemd.tmpfiles` wouldn't work as we need it to persist across node restarts.
