From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Mon, 03 Jul 2017 00:53:54 +0000
Message-ID: <26805.c312527687@nixpkgs.nixlore.dev>
In-Reply-To: <26805@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#issuecomment-312527687
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm but as those involve the module system, they're probably overkill. I don't see much precedent for the sort of tests I want to write, so I might have to make it up

------

Fixed a few random things, but binutils still won't build. Issue seems to be some vendored-in, yacc-generated file for LD (`ldgram.c`) that it wants to regenerate but has no rule for.

**edit** http://hydra.nixos.org/build/55574537/nixlog/1 is log, `/nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/bash ./../ylwrap ldgram.y y.tab.c ldgram.c y.tab.h ldgram.h y.output ldgram.output -- bison -y  -d` I guess is rule, which appears to me to work fine running in shell.
