From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages_latest.campl4: init at 4.08+1
Date: Thu, 08 Aug 2019 20:47:28 +0000
Message-ID: <66343.c519681495@nixpkgs.nixlore.dev>
In-Reply-To: <66343@nixpkgs.nixlore.dev>
References: <66343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66343#issuecomment-519681495
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the ocamlPackages_latest.* package set isn't a hydra jobset, a nix-review will return nothing. However, you can test on master:
```
nix-build -A ocamlPackages_latest.zarith # fails
git fetch origin pull/66343/head:campl4
git co campl4
nix-build -A ocamlPackages_latest.zarith # succeeds, but takes a while to build
```
