From: "s-and-witch" <s-and-witch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell deps that use backpack get mangled
Date: Wed, 03 Jan 2024 10:42:22 +0000
Message-ID: <40128.c1875163881@nixpkgs.nixlore.dev>
In-Reply-To: <40128@nixpkgs.nixlore.dev>
References: <40128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40128#issuecomment-1875163881
X-GitHub-Login: s-and-witch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello there.

I want to investigate this issue, but I'm not familiar with haskell4nix infra and don't know much about Cabal, so, as the first step, I just came up with self-contained reproducer that works with modern nixpkgs: https://github.com/s-and-witch/backpack-example

The error in my reproducer differs from the one mention in the topic start, and I don't actually know if this is the same issue, or I just found the other one. 

Anyway, Cabal library want `usecases-0.1.0.0-5NHg...+HmuJ...` package to be produced from `usecases-0.1.0.0-5NHg... (UseCases as UseCasesProd) requires (Sig as Prod)` statement. May anyone guide me on how I may fix it (or at least point to the links to the related sources, so I would be able to came up with a fix prototype?).
