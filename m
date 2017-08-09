From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Fix support for qtbase-setup-hook
Date: Wed, 09 Aug 2017 16:34:53 +0000
Message-ID: <28065.c321310248@nixpkgs.nixlore.dev>
In-Reply-To: <28065@nixpkgs.nixlore.dev>
References: <28065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28065#issuecomment-321310248
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin Thanks for merging! This allows us to take upon remaining issues without delaying buildable `staging`:
1) let `patchelf --shrink-rpath` do this work of `ld-wrapper`
2) fix `qtbase-setup-hook` to support `nix-shell '<nixpkgs>' -A qt5.qttools`
3) ignore the argument to the linker after `-o` (https://github.com/NixOS/nixpkgs/pull/27657#pullrequestreview-55036322)
