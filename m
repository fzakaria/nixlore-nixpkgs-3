From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dns-root-data: 2017-08-29 -> 2017-10-24
Date: Mon, 20 Nov 2017 09:22:11 +0000
Message-ID: <31331.c345637015@nixpkgs.nixlore.dev>
In-Reply-To: <31331@nixpkgs.nixlore.dev>
References: <31331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31331#issuecomment-345637015
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat: dns-root-data changed again a few days ago. I think the problem with the binary cache is that this doesn't properly work for nix-stores some place else than "/nix/store" (which is the case for my custom HPC install), as the install prefix is somehow used in computing the hash for the store path.
Can this be circumvented somehow so $HOME/nix/store stores can also make use of the binary cache for this kind of data?
