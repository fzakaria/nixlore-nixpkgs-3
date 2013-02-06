From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-7.0.4-binary build failure: ghc-cabal unsupported operation
Date: Wed, 06 Feb 2013 09:56:49 +0000
Message-ID: <286.c13174358@nixpkgs.nixlore.dev>
In-Reply-To: <286@nixpkgs.nixlore.dev>
References: <286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286#issuecomment-13174358
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy, unless I'm mistaken, the error appears to occur with the binary version of GHC that Nix downloads for bootstrapping purposes. I don't think there's any way around this issue other than updating the kernel.

Apparently, the issue has been fixed in GHC 7.2.1. So what we could is to use that compiler (or maybe 7.4.1?) for bootstrapping instead of 7.0.4. @kosmikus, what do you think about that?
