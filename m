From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] glibc: read a per-DSO resolution-cache note (stat-storm #481620)
Date: Sun, 20 Dec 2026 00:15:16 +0000
Message-ID: <535735.c7877303147@nixpkgs.nixlore.dev>
In-Reply-To: <535735@nixpkgs.nixlore.dev>
References: <535735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535735#issuecomment-7877303147
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>    * [@blitz](https://github.com/blitz) kindly [built a POC for an LD_AUDIT plugin implementing the same functionality](https://github.com/blitz/nix-ld-cache-lookup/). Thank you! I'll do my best to prepare a PR for nixpkgs in the next few weeks to integrate this + the setup-hook from this PR. I think that's a good way forward because
>       
>      * It's fully opt-in: we can ask people to test the plugin and report bus and they get better performance in return.
>      * As [@domenkozar](https://github.com/domenkozar) mentioned, Guix's approach per-package ld.so.cache is proven at scale. We can do the same without forcing this into every production workload while unproven.

I've been playing around with @blitz's `LD_AUDIT` implementation [here](https://github.com/Skyb0rg007/nix-ld-cache-lookup/tree/freestanding), making it freestanding (using Linux's nolibc) and implementing a `patchelf` [PR](https://github.com/NixOS/patchelf/pull/690) to add `DT_AUDIT` annotations to ELF libraries.

The bad news: glibc's [`rtld-audit(7)`](https://man7.org/linux/man-pages/man7/rtld-audit.7.html) implementation is *very* slow. I could only find a speedup in load time for binaries with over 1200 shared libraries -- programs with less libraries were faster without any audit plugin. Maybe it could still be useful for programs like browsers or imagemagick, but using it is slower for `devenv version`. I think that most of the reason is because glibc uses `dlmopen` for audit libraries, though I could be mistaken.

Unless someone else can benchmark an improvement, I think any `rtld-audit`-based solution to this problem will just not be worth it.
