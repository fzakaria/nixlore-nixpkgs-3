From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traefik: 1.5.2 -> 1.6.2
Date: Tue, 29 May 2018 16:35:03 +0000
Message-ID: <41208.c392843536@nixpkgs.nixlore.dev>
In-Reply-To: <41208@nixpkgs.nixlore.dev>
References: <41208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41208#issuecomment-392843536
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as for [Profpatsch/yarn2nix](https://github.com/Profpatsch/yarn2nix), for now I simply tried packaging the node subproject from a Træfik source checkout:

```shell
$ cd webui
$ yarn2nix ./jsprotect/yarn.lock > npm-deps.nix
$ yarn2nix --template ./jsproject/package.json > npm-package.nix
# add default.nix from yarn2nix' README, replacing /path/to/yarn2nix
$ nix-build
```

with `yarn2nix` pointing to the result of a fresh `nix-build` of the [Profpatsch/yarn2nix](https://github.com/Profpatsch/yarn2nix) repo.
