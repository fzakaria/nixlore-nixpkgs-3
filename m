From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] picard: add optional qtmultimedia dependency
Date: Fri, 27 Mar 2020 11:35:57 +0000
Message-ID: <83482.rc399203063@nixpkgs.nixlore.dev>
In-Reply-To: <83482.rc399158537@nixpkgs.nixlore.dev>
References: <83482@nixpkgs.nixlore.dev> <83482.rc399158537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83482#discussion_r399203063
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/picard/default.nix b/pkgs/applications/audio/picard/default.nix
> @@ -1,7 +1,12 @@
> -{ stdenv, python3Packages, fetchFromGitHub, gettext, chromaprint, qt5 }:
> +{ stdenv, python3Packages, fetchFromGitHub, gettext, chromaprint, qt5, enablePlayback ? false }:

TBH, now I notice this feature doesn't seem to work yet, but it does exist:

![NUX-selection:2020 03 27-13:54:15](https://user-images.githubusercontent.com/10998835/77749871-b36dce80-701a-11ea-9247-5eaf4867b51e.png)

See the player at the bottom.

Also, launching `picard` with `--debug` gives:

```
...
D: 14:05:23,792 /nix/store/fgfg1gy5mwigm7a4h67vqv3plhax11q1-picard-2.3.1/lib/python3.7/site-packages/picard/ui/playertoolbar.__init__:91: Internal player: QtMultimedia available, initializing QMediaPlayer
D: 14:05:23,800 /nix/store/fgfg1gy5mwigm7a4h67vqv3plhax11q1-picard-2.3.1/lib/python3.7/site-packages/picard/ui/playertoolbar.__init__:98: Internal player: available, QMediaPlayer set up
...
```

I tested both latest version and `master` and I opened upstream bug report: https://tickets.metabrainz.org/browse/PICARD-1794 .
