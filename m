From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add csdp support for Micromega tactics in Coq.
Date: Mon, 16 Nov 2015 22:31:06 +0000
Message-ID: <9765.c157192149@nixpkgs.nixlore.dev>
In-Reply-To: <9765@nixpkgs.nixlore.dev>
References: <9765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9765#issuecomment-157192149
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Soft dependencies are generally bad, so I prefer to keep it as is.  To give an example, I really don't like the case where two people have the exact same version of coq, yet one person can check a given proof, but the other person cannot.

If csdp doesn't build on darwin, then you can patch the csdp derivation to return null on darwin systems.
