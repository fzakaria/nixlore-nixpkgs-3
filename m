From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchbower: add git to build inputs
Date: Wed, 14 Sep 2016 23:09:59 +0000
Message-ID: <18569.c247184671@nixpkgs.nixlore.dev>
In-Reply-To: <18569@nixpkgs.nixlore.dev>
References: <18569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18569#issuecomment-247184671
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @abuibrahim, thanks for tracking it down and making the pull request.

I have realised what's happened is that the PATH wrapping of bower2nix and fetch-bower got lost in the transition from npm2nix → node2nix. It was originally here [pkgs/top-level/node-packages.nix:67](https://github.com/NixOS/nixpkgs/blob/457eddd/pkgs/top-level/node-packages.nix#L67).

Would you mind if I fixed this by putting the PATH wrapping back into the new `nodePackages`? That solution might be better because it means the programs will always have access to git in any environment. I am about to submit a PR for updating bower2nix from 3.0.1 → 3.1.0 anyway.
