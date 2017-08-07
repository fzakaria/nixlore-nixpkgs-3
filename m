From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trivial-builders: use shellcheck instead of 'sh -n'
Date: Mon, 07 Aug 2017 21:28:24 +0000
Message-ID: <28001.c320785769@nixpkgs.nixlore.dev>
In-Reply-To: <28001@nixpkgs.nixlore.dev>
References: <28001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28001#issuecomment-320785769
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not really my point here, it's currently not used anywhere so this is indeed not a mass rebuild. However if people start using it (that's the point 😄) this will trigger rebuilds each time something in the haskell infrastructure changes. And if somebody doesn't know this it could even end up in the stdenv, etc.
The current check isn't as nice, but it can be used safely everywhere.
