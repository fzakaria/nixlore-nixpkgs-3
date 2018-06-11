From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcsc-lite-not-found - alioth.debian.org decommissioned:
Date: Mon, 11 Jun 2018 22:58:58 +0000
Message-ID: <41790.c396412955@nixpkgs.nixlore.dev>
In-Reply-To: <41790@nixpkgs.nixlore.dev>
References: <41790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41790#issuecomment-396412955
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, the actual source location is preferable, provided that it's reliably up.  I actually didn't know about the upstream URL so I just followed debian from A -> B, but I'll submit a PR to the staging branch to swap it to your commit.

When a low-level package changes, Nix has to rebuild hundreds of other packages; this uses a lot of resources on the build farm, but also means users have to essentially re-download their system, since everything gets rebuilt.  To avoid wasting CPU/space/bandwidth for everyone, we have the `staging` branch, which batches several large changes and gets merged when stable into master, so that we have fewer universe rebuilds.  It also allows us to incubate changes that may break other packages, and avoid exposing them to users of `master` until it's good to go.
