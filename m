From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiledb: init at 1.6.3
Date: Tue, 27 Aug 2019 15:29:20 +0000
Message-ID: <67187.c525354950@nixpkgs.nixlore.dev>
In-Reply-To: <67187@nixpkgs.nixlore.dev>
References: <67187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67187#issuecomment-525354950
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tdenniston if you want to experiment locally on a linux box, you can follow these steps:

- install nixpkgs: https://nixos.org/nix/download.html
- then do:
```
git clone git@github.com:NixOS/nixpkgs.git
cd nixpkgs
git fetch pull/67187/head:tiledb   # fetch this PR and assign it to the branch  tiledb
git checkout tiledb
nix-build -A tiledb
```
nixpkgs will pull down or build all of your dependencies, then attempt to build the tiledb package.
