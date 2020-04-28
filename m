From: "Sorixelle" <Sorixelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elixir's setupHook causes compiler to emit warnings for all code
Date: Tue, 28 Apr 2020 05:38:56 +0000
Message-ID: <85265.c620392058@nixpkgs.nixlore.dev>
In-Reply-To: <85265@nixpkgs.nixlore.dev>
References: <85265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85265#issuecomment-620392058
X-GitHub-Login: Sorixelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think ERL_LIBS is used to facilitate building Elixir apps/libraries through Nix, since (if I'm understanding the BEAM ecosystem in Nix correctly) each Mix dependency is intended to be built as an individual derivation, and provided through ERL_LIBS to work around Mix's network-dependent dependency fetching/resolving. Although, I don't see any scenario where having Elixir itself in ERL_LIBS would be useful.
