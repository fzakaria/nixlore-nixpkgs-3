From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: compilation with stack fails because argument list to hsc2hs is too long
Date: Wed, 06 Mar 2019 23:53:17 +0000
Message-ID: <49206.c470324743@nixpkgs.nixlore.dev>
In-Reply-To: <49206@nixpkgs.nixlore.dev>
References: <49206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49206#issuecomment-470324743
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 I haven't looked into this issue deeply on the Cabal-side, but it appears to be occurring when cabal calls `hsc2hs` (and not when compiling Haskell modules normally).

My guess is that https://github.com/haskell/cabal/pull/5356 fixed the problem when compiling Haskell modules, but there is still a lingering problem when calling external programs (like `hsc2hs`).
