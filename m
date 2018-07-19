From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Feature/no more haskell libs
Date: Thu, 19 Jul 2018 23:37:03 +0000
Message-ID: <43713.c406445554@nixpkgs.nixlore.dev>
In-Reply-To: <43713@nixpkgs.nixlore.dev>
References: <43713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43713#issuecomment-406445554
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib.closePropagation` disregards the many different types of dependencies we have. It's possible that doesn't bite haskell because we only propoagated `buildInputs`, but it doesn't really bode well with me, as now I have to reason about two different types of propagation. I mean, I'd love to ditch bash-based propagation entirely, and do nix-based everywhere, but doing that piecemeal just leads to more complexity.

I suppose one could argue I also want `strictDeps` everywhere, and am advocating doing it piecemeal, so why's this different. But we already but in that case we already have the two cases (with and without `strictDeps`) and I am trying to get rid of one.
