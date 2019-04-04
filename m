From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: invalid instruction in libmpir
Date: Thu, 04 Apr 2019 06:48:29 +0000
Message-ID: <58950.c479772432@nixpkgs.nixlore.dev>
In-Reply-To: <58950@nixpkgs.nixlore.dev>
References: <58950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58950#issuecomment-479772432
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is `libmpir.so` from `mpir` package, right?

Did you try removing the downloaded version and rebuilding `mpir` with `--option binary-caches ''` ? Just to confirm that the problem is indeed that 'ix-3xxx` generation is too old for our current build.

@timokau as the primary use is `mpir` → `arb` → `sage` you might have some opinion about the target choice…
