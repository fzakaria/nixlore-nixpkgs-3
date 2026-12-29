From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjxl: make encoding ~1.5x faster by enabling AVX-512
Date: Tue, 29 Dec 2026 05:17:23 +0000
Message-ID: <608462.c8175248182@nixpkgs.nixlore.dev>
In-Reply-To: <608462@nixpkgs.nixlore.dev>
References: <608462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608462#issuecomment-8175248182
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229051723.TAwNm5LhIKsHLaya1xwOj3voMldpOXp2ZsqFvXMkg_Q@z>

How is this supposed to work on older CPUs without AVX-512 instructions? Should `lib.systems.architectures.predicates.avx512Support` be used? By default Nixpkgs supports the lowest common denominator for the broadest compatibility which usually means no optimizations like this… (for better or worse since the cache size could/would get massive supporting all combinations)

This is why I heave personally compiled for years a lot of these AV formats for my CPU on NixOS so I understand the desire.
