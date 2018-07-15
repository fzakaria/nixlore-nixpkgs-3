From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Sun, 15 Jul 2018 13:02:04 +0000
Message-ID: <41340.c405090622@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-405090622
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I've bisected and https://github.com/NixOS/nixpkgs/compare/114a9b625386e3ca4e142dce6ce8bcfcabea8fe3...469fd8983276d851c19827cd9e78a89dd53a5914 (part of https://github.com/NixOS/nixpkgs/pull/26805/commits) is where the first time `LDFLAGS` start to be duplicated in nixpkgs history.

@Ericson2314 could you explain why that's happening?
