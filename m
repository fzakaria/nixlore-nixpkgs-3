From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add NVIDIA licenses
Date: Mon, 17 May 2021 12:50:47 +0000
Message-ID: <76233.c842298307@nixpkgs.nixlore.dev>
In-Reply-To: <76233@nixpkgs.nixlore.dev>
References: <76233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76233#issuecomment-842298307
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be sane to assume that in most practical cases the downstream derivations (e.g. pytorch) would only link against `libcuda.so`? That is, they would not distribute modified cuda parts directly, but only reference them as paths in other derivations.

If we could introduce a special license in nixpkgs (like `unfreeRedistributable` but... not-redistributable) that would mark a derivation that it is to be omitted from the closure when uploading to the cache... we could deliver binary cache for pytorch, and each user would "build" `libcuda.so` from scratch (as it is done now, if understand it right) by downloading an unmodified binary and patching the headers _locally_. This would be cheap, compared to building pytorch

@domenkozar I'm wondering, would that be something that cachix could do?
