From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use a newer transformers/mtl than the one bundled with GHC
Date: Tue, 13 Jan 2015 14:35:45 +0000
Message-ID: <5649.c69752485@nixpkgs.nixlore.dev>
In-Reply-To: <5649@nixpkgs.nixlore.dev>
References: <5649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5649#issuecomment-69752485
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, yes, that's exactly where it failed :grinning:

@thoughtpolice Any chance this can be improved in the future? It seems like having _either_ an unoverridable core `ghc` library that doesn't depend on anything else (i.e. is just primitives) or an overridable `ghc` library that depends on core packages but can be rebuilt against newer version of them would solve our problem, it's just the combination that bites us. Could `ghc` be broken up into overridable and non-overridable parts?
