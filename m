From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpfr: 3.1.6 -> 4.0.1
Date: Thu, 26 Apr 2018 20:34:23 +0000
Message-ID: <36620.c384780097@nixpkgs.nixlore.dev>
In-Reply-To: <36620@nixpkgs.nixlore.dev>
References: <36620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36620#issuecomment-384780097
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we maybe create a hydra jobset to test this upgrade? The major version changelog is [here](http://www.mpfr.org/mpfr-4.0.0/). Skimming it, this seems to be potentially interesting:

- MPFR now depends on GMP 5.0+ instead of 4.1+.
- API change: Applications that call GMP's mp_set_memory_functions function to change the allocators must first call the new function mpfr_mp_memory_cleanup in all threads where MPFR is potentially used; this new function is currently equivalent to mpfr_free_cache. The reason is that the way memory allocation is done by MPFR has changed (again), so that the current GMP allocators are used (since for some applications, the old allocators may become invalid). Note: Freeing the caches like this might have a performance impact on some particular applications; if this is an issue, this could be handled for a future MPFR version.
- The behavior of the mpfr_set_exp function changed, as it could easily yield undefined behavior in some cases (this modifies both the API and the ABI).
- In function mpfr_urandom, the next random state no longer depends on the current exponent range and the rounding mode. The exceptions due to the rounding of the random number are now correctly generated, following the uniform distribution.
- Old, deprecated macros mpfr_add_one_ulp and mpfr_sub_one_ulp removed. The mpfr_next* functions should be used instead.
- Dropped K&R C compatibility.
