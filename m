From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib: include a `pow` function
Date: Thu, 31 May 2018 18:02:55 +0000
Message-ID: <41251.c393621543@nixpkgs.nixlore.dev>
In-Reply-To: <41251@nixpkgs.nixlore.dev>
References: <41251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41251#issuecomment-393621543
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could also just call it `pow64`, if that works on 32 bits platforms.

My concern with this thread is that it would become a bikeshed issue. Even if the name `pow_pow_pow_pow_pow` would be used, that would be better than everyone having their own version of basic functions.

I don't know of the performance overhead of having almost everything in `<math.h>` (or in some existing functional programming language's math library) as primitives, but I would perhaps just generate a corresponding Nix standard library out of that. For documentation one can then just write a link to some other system and there is no extra investment if you already happen to know that other language. To a certain extent this has been done with the list functions already.

If backwards compatibility is a concern, we could just introduce `lib1.math` and `lib2.math`, and keep the various lib versions around either forever or for a decade.
