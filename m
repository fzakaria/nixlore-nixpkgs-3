From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setup hooks are polluting NIX_LDFLAGS
Date: Mon, 07 May 2018 19:40:12 +0000
Message-ID: <40046.c387179320@nixpkgs.nixlore.dev>
In-Reply-To: <40046@nixpkgs.nixlore.dev>
References: <40046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40046#issuecomment-387179320
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting read. I once read through the nix-pills before they were hosted on nixos.org. Didn't know they were still being updated.
One question about the setup hooks: 
As far as I understood we get some dependencies multiple times, because of the way the dependency-graph is traversed. What is the reason we cannot simply:
- collect all inputs
- `sort | uniq` the inputs
- run all the `nix-support/setup-hook` files in that order?
