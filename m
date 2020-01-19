From: "ljli" <ljli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libguestfs: fix perl commands
Date: Sun, 19 Jan 2020 09:42:11 +0000
Message-ID: <77996.c575985659@nixpkgs.nixlore.dev>
In-Reply-To: <77996@nixpkgs.nixlore.dev>
References: <77996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77996#issuecomment-575985659
X-GitHub-Login: ljli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I addressed the review comment.
Regarding refactoring, I tried to use `perl.withPackages`. The libguestfs perl commands depend on a perl module path in the derivation itself (second `--prefix PERL5LIB` argument to `makeWrapper`). But `perl.withPackages` produces a wrapped `perl` that simply sets `PERL5LIB`, overwriting the inherited `PERL5LIB` content without adding to it. I wasn't sure how to deal with that.
