From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix test evaluation in restrict-eval
Date: Thu, 15 Nov 2018 01:15:16 +0000
Message-ID: <50342.c438879301@nixpkgs.nixlore.dev>
In-Reply-To: <50342@nixpkgs.nixlore.dev>
References: <50342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50342#issuecomment-438879301
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-relatedly: this change also unbreaks evaluation when manually running `nix-build --option restrict-eval true nixos/release.nix -A tests.env`, as well as being a hotfix for the current ofborg issue :)

Also, it looks like this was not actually the cause of hydra not advancing, so for hydra the point here is moot.
