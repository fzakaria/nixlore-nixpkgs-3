From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtwebkit build is aborted because of log size
Date: Mon, 09 Sep 2019 18:30:43 +0000
Message-ID: <68341.c529608405@nixpkgs.nixlore.dev>
In-Reply-To: <68341@nixpkgs.nixlore.dev>
References: <68341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68341#issuecomment-529608405
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some investigation @ the NixOS meetup we've noticed that Hydra seems the be building the wrong package as the logs are referring to building `qtwebkit` but it should actually be building `messagelib`.

One idea is that the mirror for `messagelib` has the wrong source. The other is that Hydra is messed up.

The changes between `.0` & `.1` for `messagelib` (between it working and it breaking) are very minor and don't seem to reference `qtwebkit` in the changes.

I've tried taking the release build for `messagelib` (re-archiving `.tar.gz` -> `.tar.xz`) and comparing the sha256 to the one in the KDE folder's `srcs.nix` and they do not match however my sha doesn't match anything in `srcs.nix` and it's easy for my release from the KDE GH to be different to the mirror anyway.
My SHA: `f6bbe0726ac821bb9bd352e1ac0e68f14d78b0e5dab2f03cff55adc92613fd5f`
Nixpkgs SHA: `ec43d913028124a49eaa440e4b55dba23b6ab503728b897a3ad8e1fc5e446802`
