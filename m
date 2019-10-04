From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] beets: use new essentia package for absubmit plugin
Date: Fri, 04 Oct 2019 13:26:38 +0000
Message-ID: <70392.rc331499738@nixpkgs.nixlore.dev>
In-Reply-To: <70392.rc331483672@nixpkgs.nixlore.dev>
References: <70392@nixpkgs.nixlore.dev> <70392.rc331483672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70392#discussion_r331499738
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
> @@ -6,52 +6,56 @@
> [...]
> -, enablePlaylist       ? true
> -, enableReplaygain     ? true, bs1770gain ? null
> -, enableSonosUpdate    ? true
> -, enableSubsonicupdate ? true
> -, enableThumbnails     ? true
> -, enableWeb            ? true
> +, enableAcousticbrainz        ? true
> +# The closure size will grow rather big if this'll be enabled

TBH, I didn't check that with `nix path-info` when I wrote this. But, I know that the main dependency for this plugin [`essentia`](https://github.com/NixOS/nixpkgs/pull/70389), which I've packaged as well is pretty big. You are invited to look at [it's dependencies](https://github.com/NixOS/nixpkgs/pull/70389/files#diff-d225c5ff5f54e1f2004b2dbf7de01093R52) to get a sense.

Never the less, in a branch where all of the necessary PRs are merged, I've calculated the difference in the closure size by doing the following:

1. Besides my own overlay for beets, which overrides `beets` with `beets = super.beets.override { .. }`, I've created another derivation named `beets-closure-test` with the only difference of this plugin disabled.
2. I ran `nix-build -A beets` and `nix-build -A beets-closure-test`.
3. I ran the following commands and here are the results:

```sh
$ nix path-info -f. -sr beets-closure-test | awk '{ sum += $NF; }END{ print sum; }' | numfmt --to=iec
706M
$ nix path-info -f. -sr beets | awk '{ sum += $NF; }END{ print sum; }' | numfmt --to=iec
977M
```

That's more then a 1/4 of a Gb.
