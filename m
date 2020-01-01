From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Added micronucleus
Date: Wed, 01 Jan 2020 23:24:52 +0000
Message-ID: <76621.c570092254@nixpkgs.nixlore.dev>
In-Reply-To: <76621@nixpkgs.nixlore.dev>
References: <76621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76621#issuecomment-570092254
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails on darwin, because upstreams makefile hardcodes `CC` to `gcc`, which doesn't exist there.

You could try setting `CC = if stdenv.isDarwin then "clang" else "cc";` if that's all to get it working, or add remove darwin from `meta.platforms`.
