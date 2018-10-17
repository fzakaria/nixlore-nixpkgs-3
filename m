From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/76] [WIP] X11 updates and refactor
Date: Wed, 17 Oct 2018 12:29:40 +0000
Message-ID: <48549.c430608719@nixpkgs.nixlore.dev>
In-Reply-To: <48549@nixpkgs.nixlore.dev>
References: <48549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48549#issuecomment-430608719
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill i'll look into your `xorg-proto` stuff this weekend, until then maybe i'll learn some perl to rewrite parts of `generate-expr-from-tarballs.pl`:

1. add some special handling for `*-proto` and replace their sources and dependencies with the ones defined in `xorg-proto` (for that particular package)
2. maybe parallelize the `generate-expr-from-tarballs.pl` - it's a real pain to go through one package at a time or to cheat and use `git add -p`-magic to do (mass) updates
