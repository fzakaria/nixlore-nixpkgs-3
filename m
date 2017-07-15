From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox: 0.74 -> svn
Date: Sat, 15 Jul 2017 19:34:31 +0000
Message-ID: <26763.r50195260@nixpkgs.nixlore.dev>
In-Reply-To: <26763@nixpkgs.nixlore.dev>
References: <26763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26763#pullrequestreview-50195260
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I agree that the situation with dosbox is unfortunate. The latest release is quite old, but according to #dosbox on freenode should be stable.

So I think we should do the same as for wine: keep the old version, but add the svn version as `dosbox-unstable` until  a new dosbox version is released. To do that, copy `default.nix` to a new `unstable.nix` file, restore the original `default.nix` and include the new package as `dosbox-unstable` in `all-packages.nix`.

Additionally, it would be nice if you could list yourself as a maintainer of the new package. For this, you first need to add yourself to `lib/maintainers.nix` if you haven't done so already and then set `meta.maintainers` (look at other packages to see how this is done).
