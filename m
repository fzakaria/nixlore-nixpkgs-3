From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: introduce a patches file in <pkg>/nix-support/
Date: Fri, 27 Jan 2023 11:58:54 +0000
Message-ID: <61974.r1272565687@nixpkgs.nixlore.dev>
In-Reply-To: <61974@nixpkgs.nixlore.dev>
References: <61974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61974#pullrequestreview-1272565687
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't really get the point of this.

If you have an output path on a system but not the accompanying derivation, you're likely managing that system remotely and in that case you have the nix expressions handy.

Then also the patches are put into the `dev` output which you'll likely not actually have in a system closure as that's part of the build-time closure at best.

Next problem is a minor one but it's still smelly: The patches are now referenced by the dev output which means they become part of its closure. Build-time deps leaking into the output paths doesn't feel right.

***

If you have the need to audit your systems, you should use the Nix expressions directly.  
The state of a system should always be a direct result of the Nix expressions, so looking at it should contain no more information than was available before which means there's no point looking at it other than to verify it's indeed the result of some Nix expressions.
