From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: Fix gradle on Linux to find libstdc++.so.6 reference.
Date: Tue, 05 Apr 2016 21:42:22 +0000
Message-ID: <14454.c205995914@nixpkgs.nixlore.dev>
In-Reply-To: <14454@nixpkgs.nixlore.dev>
References: <14454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14454#issuecomment-205995914
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading the discussion, it appears this could be closed?

It's not clear to me how we could really support arbitrary plugins installed outside Nix's purview. The real solution is to push plugins into nixpkgs or extend the gradle expression to permit users to specify plugins via `nixpkgs.config`. Now, if adding `stdenv.cc` to the library search path via the wrapper is all that's required to support 99.9% of plugins, then perhaps it IS worth it to hold our nose and just do it. As a non-user, it's hard to evaluate the trade-offs in this particular case. In general I'd be against such solutions, as they violate the Nix way.
