From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv for nix-shell is broken on master
Date: Wed, 19 Jul 2017 16:19:16 +0000
Message-ID: <27493.c316439614@nixpkgs.nixlore.dev>
In-Reply-To: <27493@nixpkgs.nixlore.dev>
References: <27493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27493#issuecomment-316439614
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I propose we fix this long-term by teaching `nix-shell` about `pkgs.bashInteractive`. 

2% of nixpkgs source code is bash and most of our infrastructure tests that, while we impurely depend on system bash for nix-shell.
