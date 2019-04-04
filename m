From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: Split boot libraries into individual outputs
Date: Thu, 04 Apr 2019 18:24:12 +0000
Message-ID: <43017.c480010194@nixpkgs.nixlore.dev>
In-Reply-To: <43017@nixpkgs.nixlore.dev>
References: <43017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43017#issuecomment-480010194
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirelagin Are you / Serokell still interested in this sort of thing? I lay out in https://gitlab.haskell.org/ghc/ghc/issues/16503 how we're pretty close to being able to build a stage1 GHC that doesn't assume any bootstrapping plan, rather reading everything it needs from the `settings` file. That + some jerry-rigging in Nix along these lines would allow cross compiling to any platform. A build = host "cross compile" then in turn allows building another "stage 1" compiler (as far as GHC's own build system is concerned) that when told in `settings` to enable GHCi, TH, etc won't crash but work properly; i.e. is as good as a normal stage 2 proper native GHC build.
