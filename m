From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kill libiconvOr*
Date: Mon, 09 Feb 2015 08:14:26 +0000
Message-ID: <6166.c73471306@nixpkgs.nixlore.dev>
In-Reply-To: <6166@nixpkgs.nixlore.dev>
References: <6166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6166#issuecomment-73471306
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy, the advantage of `staging` is that binaries are already available when that branch gets merged into `master`, because Hydra has already built them. If you go to `master` directly, then everyone who doesn't have the ability to re-compile the whole world is essentially blocked from updating their system (or even individual packages) for the next few days.

Another important reason for using `staging` is that we, as a community, set that branch up to be used for the collecting mass-rebuilding changes, and there is value in adhering to the rules that a community gives itself, even if those rules might be inconvenient for an individual at a given time, because if individuals frequently don't play by those rules, then they set an example for others to do the same thing, and eventually the community might fall apart in the sense that it no longer even tries to act as a collective.

In other words, `staging` is useful from both a technical and a social point of view.
