From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Build Failure]: Unable to build in texlive from scratch to a custom NIX_STORE
Date: Mon, 24 Sep 2018 14:41:25 +0000
Message-ID: <47157.c423999017@nixpkgs.nixlore.dev>
In-Reply-To: <47157@nixpkgs.nixlore.dev>
References: <47157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47157#issuecomment-423999017
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As to your glibc question: I would guess that previously you used the prebuilt glibc from `cache.nixos.org`, but some change you made in your local fork triggered a local glibc rebuild, which fails with your old kernel. Or maybe you disabled binary caches and forced a complete rebuild of everything.

Anyway, If you really must use this old kernel, my advice is to use a current version of nixpkgs and not make any modifications that require a local rebuild of glibc or other low level packages, just use the prebuilt versions from the cache. Some things should work with the old kernel, some will not - it's an unsupported configuration.
