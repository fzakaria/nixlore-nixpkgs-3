From: "bsima" <bsima@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heroku: 3.43.16 -> 6.6.14
Date: Thu, 10 May 2018 00:23:05 +0000
Message-ID: <25983.c387913836@nixpkgs.nixlore.dev>
In-Reply-To: <25983@nixpkgs.nixlore.dev>
References: <25983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25983#issuecomment-387913836
X-GitHub-Login: bsima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround until this gets finished, here's how I got heroku cli installed on NixOS 18.03
```sh
git clone https://github.com/heroku/cli.git heroku-cli
cd heroku-cli
nix-env -f '<nixpkgs>' -iA nodePackages.node2nix
node2nix -8
nix-build -A package
nix-env -i ./result
heroku login
```
