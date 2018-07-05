From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: Split boot libraries into individual outputs
Date: Thu, 05 Jul 2018 14:35:23 +0000
Message-ID: <43017.c402743316@nixpkgs.nixlore.dev>
In-Reply-To: <43017@nixpkgs.nixlore.dev>
References: <43017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43017#issuecomment-402743316
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirelagin I'll post more when I'm not on my phone (happy to also chat on IRC today), but the short answer to all of those is https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/splice.nix hasn't been done for Haskell packages sets, so all the usual magic of getting the right version doesn't work. I do hate splicing, but maybe I just need to make a `newScopeWithSlicing` so Haskell and all the other users of `newScope` will not wet the bed with cross.

CC @matthewbauer
