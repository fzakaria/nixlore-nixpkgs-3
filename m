From: "Abdillah" <Abdillah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate explicit setting of `phases = [...]`
Date: Fri, 09 Oct 2026 22:25:03 +0000
Message-ID: <28910.c6090263066@nixpkgs.nixlore.dev>
In-Reply-To: <28910@nixpkgs.nixlore.dev>
References: <28910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28910#issuecomment-6090263066
X-GitHub-Login: Abdillah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feels deprecating `phases` is a trade off too big to take.
We want to avoid forgetting `fixupPhase` or other phases, despite it is actually per package choice. Then we go to such length as to deprecate `phases`, that doesn't feels right.

We should tackle the problems directly at hand: make sure `fixupPhase` not forgotten and change `autoreconfHook` mechanism that it will adds automatically the phase (or documents it better).
