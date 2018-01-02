From: "imalsogreg" <imalsogreg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add haskell-ide-engine.
Date: Tue, 02 Jan 2018 18:10:23 +0000
Message-ID: <32947.c354835321@nixpkgs.nixlore.dev>
In-Reply-To: <32947@nixpkgs.nixlore.dev>
References: <32947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32947#issuecomment-354835321
X-GitHub-Login: imalsogreg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy @Ericson2314 Looking at the error message from cabal trying to solve version constraints, I tried (a) patching hoogle 5.0.15 to accept haskell-src-exts_1_19_1 and (b) dropping the nixpkgs override that sets haskell-src-exts to 1.20.1.

This worked on my ubuntu machine. But the patch to hoogle introduces some ugly CPP to allow the newest hoogle to support both haskell-src-exts versions. So I'm wondering, is there another way to support hie-hoogle here?
