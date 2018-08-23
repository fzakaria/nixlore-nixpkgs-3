From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: update default 5 -> 6
Date: Thu, 23 Aug 2018 03:55:53 +0000
Message-ID: <39986.c415280724@nixpkgs.nixlore.dev>
In-Reply-To: <39986@nixpkgs.nixlore.dev>
References: <39986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39986#issuecomment-415280724
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh I just noticed, this stuff might be important https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/darwin/default.nix#L256

I may be mistaken but I think that's already handled, and in fact is the only reason this PR isn't a tiny trivial change in top-level :).

I'm not sure what role libxml2 plays but I'm wondering if answer might be to just `libxml2 = null` in Darwin's bootstrap LLVM? Or maybe mark it allowed if that's preferable?

Unfortunately I'm not in a good position to iterate/test/explore this, thoughts and testing from Darwin folks appreciated :).
