From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchCargoTarball: backport to 20.03
Date: Sat, 15 Feb 2020 00:57:39 +0000
Message-ID: <79981.c586535228@nixpkgs.nixlore.dev>
In-Reply-To: <79981@nixpkgs.nixlore.dev>
References: <79981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79981#issuecomment-586535228
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, thanks for the catch (and fix on spotifyd).  The systemic fix unfortunately requires another rebuild-the-world for all the legacy Rust fetches, so I sent the PR with the fix to staging.

Fortunately, it's the legacy implementation that's broken, and the new one that works, so a "workaround" is to do the upgrade work . . . details here: https://github.com/NixOS/nixpkgs/issues/79975#issuecomment-586535069

Is there a way to filer Hydra on master to show all failing Rust packages?
