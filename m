From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] netbsd.compat: fix build with musl
Date: Wed, 06 Jun 2018 14:15:27 +0000
Message-ID: <41537.c395084190@nixpkgs.nixlore.dev>
In-Reply-To: <41537@nixpkgs.nixlore.dev>
References: <41537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41537#issuecomment-395084190
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re:this PR, as-is I think the coreutils used might not run on the builder at all--consider cross-compiling to aarch64? I'm not sure best way to express these things re:strings, I think this should work though.

UPDATE: Yep, here's cross-compiling to aarch64: https://gist.github.com/dtzWill/6b5db001e14e714563a696ede76bfd62
(`nix build -f . --arg crossSystem '(import <nixpkgs/lib>).systems.examples.aarch64-multiplatform' netbsd.compat`)
