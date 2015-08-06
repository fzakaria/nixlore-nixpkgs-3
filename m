From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: doJailbreak pulls in GHC 7.8.x
Date: Thu, 06 Aug 2015 17:39:45 +0000
Message-ID: <8901.c128454511@nixpkgs.nixlore.dev>
In-Reply-To: <8901@nixpkgs.nixlore.dev>
References: <8901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8901#issuecomment-128454511
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "real fix" is not possible right now. The only version of Cabal that doesn't break Cabal files during pretty-printing is 1.20.x, but that version cannot be built with GHC 7.10.2 because it requires certain core libraries that this compiler doesn't have (`deepseq ==1.3.*, filepath >=1 && <1.4, time >=1.1 && <1.5`). We have no choice but to use a binary compiled with GHC 7.8.4 at the moment.
