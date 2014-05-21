From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libc: set the 'zonedir' from tzdata package
Date: Wed, 21 May 2014 21:04:54 +0000
Message-ID: <2447.c43813941@nixpkgs.nixlore.dev>
In-Reply-To: <2447@nixpkgs.nixlore.dev>
References: <2447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2447#issuecomment-43813941
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great summary @klao!

@edolstra: on one hand in Nix environment variables are crucial and necessary for purity, but on the other hand we have what you wrote for https://github.com/NixOS/nixpkgs/commit/447691836abd4d5f3a79492ad5b81f98c5839f8b namely that tzdata could be garbage collected while a session is using it. 

Is that still a problem? It could be worked around by adding everything that looks like a Nix path in the env vars of all processes as temporary gc roots.

So +1 from me on your proposal.
