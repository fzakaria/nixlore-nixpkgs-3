From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] Use `meta.tests` to link from packages to the tests that test them
Date: Sat, 04 Aug 2018 09:02:59 +0000
Message-ID: <44439.c410435399@nixpkgs.nixlore.dev>
In-Reply-To: <44439@nixpkgs.nixlore.dev>
References: <44439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44439#issuecomment-410435399
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using attribute paths btw. also has the benefit that `nix-instantiate --eval --strict '<nixpkgs>' -A dovecot.meta` will work, IIRC something like this was (or is) used in Hydra (edit: [hydra-eval-jobs.cc:37](https://github.com/NixOS/hydra/blob/e122d3bef3a34860588c4b444958feacf34be493/src/hydra-eval-jobs/hydra-eval-jobs.cc#L37)).
