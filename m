From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC generates link-time warnings on Darwin with LLVM/clang 4.0.0
Date: Sun, 23 Apr 2017 17:45:06 +0000
Message-ID: <25139.c296465653@nixpkgs.nixlore.dev>
In-Reply-To: <25139@nixpkgs.nixlore.dev>
References: <25139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25139#issuecomment-296465653
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @jwiegley

I ran into this last week as well.  It appears to be related to the switch to LLVM/clang 4.0.0 (for the clang stdenv).

Looks like @shlevy identified this as a problem with GHC and fixed it upstream.  See https://phabricator.haskell.org/D2823.

So it looks like the problem should be fixed in 8.2.1 and beyond, but will need to be addressed on our end for earlier versions...
