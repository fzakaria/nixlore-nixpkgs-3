From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tup: Let tup passthrough NIX_* env vars
Date: Tue, 30 Apr 2019 06:04:04 +0000
Message-ID: <60016.c487830074@nixpkgs.nixlore.dev>
In-Reply-To: <60016@nixpkgs.nixlore.dev>
References: <60016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60016#issuecomment-487830074
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil thank you, but i was already aware of this and must say that it does not really make the `nix-shell` developer workflow with tup nice.

In the end one has to *patch* the Tupfiles with those 3 `export` clauses just to be able to build anything that has external dependencies. All workflows with `tup` and `nix-shell` i tried are frustrating, which is why i wrote this patch. (And it's also frustrating to only have non-parallel builds with `tup build`. This hinders acceptance of `nix` in certain projects)
