From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove nodejs-6_x which is about to enter EOL
Date: Thu, 04 Apr 2019 19:05:54 +0000
Message-ID: <58976.c480024428@nixpkgs.nixlore.dev>
In-Reply-To: <58976@nixpkgs.nixlore.dev>
References: <58976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58976#issuecomment-480024428
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I'm fairly interested in keeping `codimd` in nixpkgs, here are some of my thoughts:

* I'm currently not sure if it's such a good idea to use `yarn2nix` in `nixpkgs` as it's been removed recently (#58424). But if we pull the needed `yarn2nix` sources to build `codimd`, I guess it should be fine for this use case to simply use a git rev which includes `git` support.
* We could simply try to regenerate the `node2nix` package set and modify the expression accordingly. We currently use Codimd 1.2.0 which should work with NodeJS 8 as well (https://github.com/codimd/server/blob/1.2.0/package.json#L136-L138), the latest version (1.3.x supports NodeJS 10 as well).

Unless anybody else wants to take over, I can attempt to do an update of `codimd` tomorrow to ensure that it's working until we have a simpler solution based on `yarn2nix`.
