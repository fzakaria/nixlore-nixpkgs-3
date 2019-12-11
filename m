From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin breakage is blocking nixpkgs-unstable and staging-19.09
Date: Wed, 11 Dec 2019 20:57:49 +0000
Message-ID: <72146.c564729663@nixpkgs.nixlore.dev>
In-Reply-To: <72146@nixpkgs.nixlore.dev>
References: <72146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72146#issuecomment-564729663
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't able to reproduce the problem easily locally so I only verified the condition with false https://github.com/NixOS/nixpkgs/pull/73572/files#diff-5d73b7be42e81b19a11c4b19c688ae96R79. Apparently functions in an if condition in combination with `set -e` behaves not at all as I was expecting.

Removed ninjaBuildPhase in #75528.
