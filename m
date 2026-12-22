From: "cherrypiejam" <cherrypiejam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers/scripts/update-typst-packages: various improvements
Date: Tue, 22 Dec 2026 06:20:51 +0000
Message-ID: <596281.c7939590957@nixpkgs.nixlore.dev>
In-Reply-To: <596281@nixpkgs.nixlore.dev>
References: <596281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596281#issuecomment-7939590957
X-GitHub-Login: cherrypiejam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR! They are good changes! 

@RossSmyth: I ran it myself and it does stop at `Dependency cycle detected: zettyp-core_0_1_0 -> zettyp-lsp_0_1_0 -> zettyp-core_0_1_0`.

The cyclic dependency is an upstream issue bc Typst doesn't support lazy eval, so it should be completely fine if we reject the detected packages. Should we make it a warning instead and skip these packages?
