From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: Enable new dtags in a way that works with binutils 2.30.
Date: Thu, 19 Jul 2018 02:39:45 +0000
Message-ID: <43531.c406136306@nixpkgs.nixlore.dev>
In-Reply-To: <43531@nixpkgs.nixlore.dev>
References: <43531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43531#issuecomment-406136306
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the final binary it is:

````
 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/ahv413v2qiasgxpz7kihar9nrvbpv9k6-libhello/lib:/nix/store/l0adcz8y05vajfi483a7qv31i03rspqq-glibc-2.27/lib]
````

But right after compiling it is:
````
 0x000000000000000f (RPATH)              Library rpath: [/nix/store/327cpbvca27xk9hpzscq8qzmk9nq6di4-hello-test/lib64:/nix/store/327cpbvca27xk9hpzscq8qzmk9nq6di4-hello-test/lib:/nix/store/ahv413v2qiasgxpz7kihar9nrvbpv9k6-libhello/lib:/nix/store/l0adcz8y05vajfi483a7qv31i03rspqq-glibc-2.27/lib:/nix/store/i5znwsdi9yybfydd1kbdrsq5s4phjm93-gcc-7.3.0-lib/lib]
````

I suppose the `patchelf --shrink-rpath` done in `fixupPhase` changes it to `RUNPATH` from `RPATH`. I guess it also explains why this issue hasn't really been noticed before. (I think without `LD_LIBRARY_PATH` working all OpenGL apps would stop working on proprietary drivers, which would obviously be noticed quickly).
