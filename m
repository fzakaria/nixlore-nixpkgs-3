From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs Contributors Guide refers to unquoted variables
Date: Thu, 29 Jun 2017 11:16:07 +0000
Message-ID: <26951.c311936599@nixpkgs.nixlore.dev>
In-Reply-To: <26951@nixpkgs.nixlore.dev>
References: <26951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26951#issuecomment-311936599
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>As such, I am *highly* disappointed by your reaction, which goes against a long history of telling people that they can modify the location of the nix store, as long as they build from source. 

Not it doesn't. It is possible to modify the location of Nix store, but
various symbols cause various amount of gotchas. In most cases people
are OK with paths matching `^[-_a-zA-Z0-9.,@/]+$`, which is the simplest
case for shell scripts and for Nix.

>@7c6f434c That sounds like "It is hard, so let's all pretend there is no bug".

It is a bug that we don't have an explicit statement about the set of
unsupported characters in the Nix store path, I don't disagree here.

But we have many problems that are more annoying in practice than this
limitation, so documenting it as a drawback of the current approach
seems to be a very natural response. We want to cheaply pass additional
CFLAGS for additional include paths via environment, so just fixing the
quotation for `$out` throughout NixPkgs is not even close to sufficient.
