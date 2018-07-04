From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: enable colors
Date: Wed, 04 Jul 2018 10:10:06 +0000
Message-ID: <42932.c402433075@nixpkgs.nixlore.dev>
In-Reply-To: <42932@nixpkgs.nixlore.dev>
References: <42932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42932#issuecomment-402433075
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I don't exactly know how logs get there in the first place, is there no command it uses to produce the logs?

Oh and this just occured to me, an alternative which sounds much better: the Nix commands themselves could detect whether they output to a tty and strip color when it's not, along with full https://bixense.com/clicolors/ support. This would automatically propagate all colors when they would be there running the commands like normal.
