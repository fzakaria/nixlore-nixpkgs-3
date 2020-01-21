From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] gcc: remove versions 4.9 and 5
Date: Tue, 21 Jan 2020 07:53:04 +0000
Message-ID: <77985.c576560186@nixpkgs.nixlore.dev>
In-Reply-To: <77985@nixpkgs.nixlore.dev>
References: <77985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77985#issuecomment-576560186
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>This is not that case, and in fact, it is nearly the opposite: this compiler is 5 years old, unmaintained (by upstream and by us), and there are literally *a dozen packages* that not only serve as legitimate, instant replacements (they compile C code, just like GCC 4.8 does!), they are objectively, literally *better in every way*: they have better security features, better optimizations, better error reporting/diagnostics, they have better *runtime efficiency*, and so on and so forth.

While I agree that if GCC4.9 is broken, it is likely to stay broken, this sentence here contains a few exaggerations.

> they compile C code, just like GCC 4.9 does

but gcc also compiles C++ code, and we do need to add some purely namespacing-related fixes when bumping compiler versions… so not really «just like» (ubt usually it is cheaper to fix the package than to fix old GCC)

> better security features, better optimizations

These work in the opposite directions with unpredictable result for a specific piece of code…

A formal UB _can_ be in the state «works as intended on al major platforms», but this set definitely shrinks with each better optimisation. Many cases _later_ receive some proper reporting (which could be a regression or an improvement compared to an UB having effectively well-known platform-dependent behaviour).

And some of the security features also have compiled-binary-runtime cost.
