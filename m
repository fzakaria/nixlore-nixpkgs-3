From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build profiling libraries in 'haskellPackages' by default?
Date: Mon, 06 Feb 2017 19:03:18 +0000
Message-ID: <22340.c277779126@nixpkgs.nixlore.dev>
In-Reply-To: <22340@nixpkgs.nixlore.dev>
References: <22340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22340#issuecomment-277779126
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only reason I want a profiling set is so I can compile my code with
profiling. Ultimately, any called library code will show up in my own
profiling by making my own calls themselves slow. I profile with the
attitude of "vendor code is efficient, my code is inefficient". Only after
ruling out my own code as being problematic do I want to start seeing the
gory internals of other code. And even then I gradually opt in and work my
way "down the stack", so to speak.

On Mon, 6 Feb 2017, 6:34 pm Renzo Carbonara, <notifications@github.com>
wrote:

> Hmm... maybe this highlights a problem, then: Seeing as "enabling profile
> information" can mean different things (depending on the flags passed to
> the compiler), does it make sense to provide a profiled Haskell package set
> at all if it won't satisfy the profiling needs of most people?
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/22340#issuecomment-277771376>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AABRjo0WwVvcRU58_P2iDoLblI4Bbm_Pks5rZ2fQgaJpZM4Lzth4>
> .
>
