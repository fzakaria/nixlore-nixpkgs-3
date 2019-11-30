From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia_x11: 2019-11.1
Date: Sat, 30 Nov 2019 17:05:45 +0000
Message-ID: <73167.c559996553@nixpkgs.nixlore.dev>
In-Reply-To: <73167@nixpkgs.nixlore.dev>
References: <73167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73167#issuecomment-559996553
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~You're no longer applying `generic` in the right place because you rewrote the expression for `stable` -- hence the `null`. If you reuse the existing structure, everything evals just fine.~

Actually, the issue is the nulling at the top of this package. You'll have to flip your if-then-else, and all is good.
