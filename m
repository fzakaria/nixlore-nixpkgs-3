From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: Split boot libraries into individual outputs
Date: Thu, 05 Jul 2018 20:29:22 +0000
Message-ID: <43017.c402843385@nixpkgs.nixlore.dev>
In-Reply-To: <43017@nixpkgs.nixlore.dev>
References: <43017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43017#issuecomment-402843385
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If splicing is not implemented for haskell packages, it means that a wrong compiler is used for `Setup.hs` as it is shifted only 1 back, not 2. `nativeGhc` should be coming from `bootPackages.bootPackages`.
