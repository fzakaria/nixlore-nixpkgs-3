From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {cc,bintools}-wrapper, ghc, libgcc: Define wrapper env vars as full paths
Date: Sat, 18 Aug 2018 15:30:05 +0000
Message-ID: <44767.c414066070@nixpkgs.nixlore.dev>
In-Reply-To: <44767@nixpkgs.nixlore.dev>
References: <44767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44767#issuecomment-414066070
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see a disadvantage: some packages tend to save these variables somewhere in the outputs, so this PR blows runtime closures for those.  Example where it results into a failure due to closure check: https://hydra.nixos.org/build/79797093

Most of these cases probably can be handled, e.g. put those files into `$dev` or something, but as usual, it's takes some work (even to discover the change).
