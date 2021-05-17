From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add NVIDIA licenses
Date: Mon, 17 May 2021 13:25:55 +0000
Message-ID: <76233.c842322905@nixpkgs.nixlore.dev>
In-Reply-To: <76233@nixpkgs.nixlore.dev>
References: <76233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76233#issuecomment-842322905
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be sane to assume that in most practical cases the downstream derivations (e.g. pytorch) would only link against libcuda.so?

We should check that no static libraries get linked. E.g. PyTorch prefers statically linking MKL and will do that when the static libraries are visible. We could prevent this by moving static libraries to separate outputs.

> If we could introduce a special license in nixpkgs (like `unfreeRedistributable` but... not-redistributable) that would mark a derivation that it is to be omitted from the closure when uploading to the cache... we could deliver binary cache for pytorch, and each user would "build" `libcuda.so` from scratch (as it is done now, if understand it right) by downloading an unmodified binary and patching the headers _locally_.

I think that is the direction to go, but I think it would require support from Hydra. AFAIK, derivations marked `preferLocalBuild` or allowSubstitutes are still added to the cache (?). Also, it would probably not work for Hydra instances where the store is just a proxy for `/nix/store` (not sure how this works in the project's Hydra instance and binary cache).
