From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: Split boot libraries into individual outputs
Date: Thu, 04 Apr 2019 19:48:26 +0000
Message-ID: <43017.c480038118@nixpkgs.nixlore.dev>
In-Reply-To: <43017@nixpkgs.nixlore.dev>
References: <43017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43017#issuecomment-480038118
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes this is in part why I was bring up the GHC side of things. The more GHC can optionally "delegate" bootstrapping to the package manager (i.e. the Nix haskell infra), the better job the package manager can do.

If you are referring to https://github.com/input-output-hk/nix-tools, I agree we should be using that :). I guess I might be a bit more optimistic in that I think once GHC has its stuff order even the current infra could also take advantage of it too, but regardless, GHC is the choke-point here.
