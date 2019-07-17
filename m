From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker.nix: Add options for named volumes and networks
Date: Wed, 17 Jul 2019 20:52:33 +0000
Message-ID: <64580.c512564030@nixpkgs.nixlore.dev>
In-Reply-To: <64580@nixpkgs.nixlore.dev>
References: <64580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64580#issuecomment-512564030
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The other option I was considering is making it easier to run some `preStart` in `docker-containers.nix`, which would probably also work. You could just run some `docker volume create foo || true` in there.

I wrote this PR hoping to improve the nix wrappers around Docker, and I have some patches for the other module down here that I need to clean up for review too.

I also realize that trying to make Docker be actually nix-compliant is a fool's errand, so maybe this entire PR is just misled.
