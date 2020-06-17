From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] glibc: 2.30 -> 2.31
Date: Wed, 17 Jun 2020 11:05:27 +0000
Message-ID: <79391.c645307705@nixpkgs.nixlore.dev>
In-Reply-To: <79391@nixpkgs.nixlore.dev>
References: <79391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79391#issuecomment-645307705
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat would you mind restarting the `nss`-build (https://hydra.nixos.org/build/122020961) as it builds locally for me?

Also, do you know why the gfortran build is marked as failed (https://hydra.nixos.org/build/122050159), the log seems fine and the failure is inherited from another (passing) job (`python37Packages.pint`: https://hydra.nixos.org/build/122011268).

If this can be fixed by restarting the affected builds, are all cached failures in the jobset-eval restarted as well? Both of these failures are preventing me from looking for actual `glibc-2.31` regressions.
