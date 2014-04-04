From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC: Optional dependency on llvm?
Date: Fri, 04 Apr 2014 16:49:06 +0000
Message-ID: <312.c39586190@nixpkgs.nixlore.dev>
In-Reply-To: <312@nixpkgs.nixlore.dev>
References: <312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312#issuecomment-39586190
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, the current state of affairs is good enough(tm). Users of
'ghcWithPackages' can simply add llvm to their environment to have
deterministic access to it. Users of ghc-wrapper, on the other hand,
have no deterministic environment to begin with, so it probably doesn't
matter anyway that llvm is found via $PATH.

I'd be in favor of closing this issue.
