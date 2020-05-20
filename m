From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 6.7.3 -> 7.0.0
Date: Wed, 20 May 2020 16:36:49 +0000
Message-ID: <88242.c631588631@nixpkgs.nixlore.dev>
In-Reply-To: <88242@nixpkgs.nixlore.dev>
References: <88242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88242#issuecomment-631588631
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JJJollyjim first of all, thanks for taking care of the update :)

My opinion on `buildGoModule` (same applies to `buildRustPackage`) has changed over time:
Though at first it seemed to me like a very convenient way to handle the language-specific build dependencies, while only having to specify a single hash to pin them all, it takes away the control Nix had over said dependencies.
I was forced a few times to update the `modSha256` as well as `cargoSha256` of some packages, because some not strictly pinned dependency changed.

Because the recent update to `buildGoModule` using `-mod=vendor` seems somewhat promising and because the change needed to go from the vendored dependencies to `buildGoModule` is quite simple, I'd be ok with giving it a try to see how stable the grafana dependencies (and all of their dependencies) are.
However, if it should come up that `vendorSha256` needs to be regularly updated, I'd suggest going for the `deps.nix` approach and trading some more generated Nix for a long term stable build.

On the major version update:
Could you add a short entry to the release notes for the upcoming release including a reference to the [upgrade instructions]?

[upgrade instructions]: https://grafana.com/docs/grafana/latest/installation/upgrading/#upgrading-to-v7-0
