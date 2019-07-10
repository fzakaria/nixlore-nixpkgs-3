From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Wed, 10 Jul 2019 17:47:42 +0000
Message-ID: <64319.c510161716@nixpkgs.nixlore.dev>
In-Reply-To: <64319@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#issuecomment-510161716
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Axel-Naumann Thanks again for your insight!

@thomasjm Are you interested in implementing this? I think we could just reuse `clang_5` and `llvm_5` and override their `src` to the "cling-patches" versions. This should simplify most problems we are dealing with here. Or we could merge this as is, but this way the `cling` will probably have conflicts with `stdenv` on darwin and `stdenvClang` on linux.
