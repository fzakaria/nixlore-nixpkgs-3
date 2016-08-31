From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_[WIP]_Replace_npm2nix_generated_package_set_by_?= =?utf-8?q?a_node2nix_generated_package=E2=80=A6?=
Date: Wed, 31 Aug 2016 11:47:39 +0000
Message-ID: <18151.c243739952@nixpkgs.nixlore.dev>
In-Reply-To: <18151@nixpkgs.nixlore.dev>
References: <18151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18151#issuecomment-243739952
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I discovered that there are still a bunch of NPM packages that are manually constructed, such as:
- azure-cli
- wring
- airfield
- statsd
- nixui
- groovebasin
- pump.io
- shout

And one package having dependencies on NPM packages:
- zed

I'm currently trying to migrate them.... IMO some of them can be automatically deployed by node2nix with some additional overrides.

Alternatively, I can leave the pkgs/top-level/node-packages\* so that they don't break, and migrate these above listed packages to node2nix later...
