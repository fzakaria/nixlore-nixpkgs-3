From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: fix mytop script
Date: Tue, 16 Jul 2019 04:31:42 +0000
Message-ID: <64646.c511660628@nixpkgs.nixlore.dev>
In-Reply-To: <64646@nixpkgs.nixlore.dev>
References: <64646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64646#issuecomment-511660628
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know exactly what's going on, but the error is coming from `mysql.connector-c`. Specifically, the `mysql_config` tool it vends has two issues:

1. The perl package tries to pass the `--embedded` flag to it but it doesn't support this flag, and
2. The `mysql_config --libs` output has that stray `/nix/store/9mf51m54d2hmj78h43n9pi31wnzdn3v5-libiconv-osx-10.12.6/lib/libiconv.dylib` argument with no flag prefix.

For contrast, the `mysql_config` vended from the root `mysql` package supports `--embedded` and does not have that stray argument.

The first error may be ignorable, but the second is obviously a problem, and I don't know what's going on there. `libiconv` is one of the `buildInputs` to the `mysql.connector-c` derivation, but aside from its presence there, I don't know why it's showing up in the `--libs` output in this fashion. Maybe the maintainer @globin might have an idea.
