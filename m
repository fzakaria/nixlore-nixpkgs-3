From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meta: Don't bypass unsupported platforms with allowBroken.
Date: Tue, 10 Apr 2018 20:49:39 +0000
Message-ID: <38639.c380241971@nixpkgs.nixlore.dev>
In-Reply-To: <38639@nixpkgs.nixlore.dev>
References: <38639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38639#issuecomment-380241971
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg 

> ```
> buildInputs = [ ... numactl ];
> ```

OK we all agree this with the null trick is bad, right? Because the null trick means there is no acknowledgement of the optionalness of the dep which is *awful*.

Your two things are *both valid*. Maybe that will help:

> ```
> buildInputs [ ... ] ++ lib.enableIfAvailable numactl;
> ```

This is for "purely optional bonus deps". You use this if you really don't care whether `numactl` is available, and just want to use it if possible. This is why it also respects the other parts of meta like `allowUnfree`.

If *B* `enableIfAvailable` depends on *C*, and *A* depends on *B-with-C*, it's *A*'s responsibility to make sure *B* uses *C*, not *B*'s. [One would probably do a `withC ? c.meta.available or false` argument to *B*.]

> ```
> buildInputs [ ... ] ++ lib.optional (stdenv.isLinux && !stdenv.isArm) numactl;
> ```

This is for a deps that are *mandatory under certain conditions*. You use this if you sometimes *need* the dependency, not merely could use it. 

So yeah, I again think this PR should be fine given your concerns, along with the "should work" vs "known good/bad" multi-state. Whether optional deps are far more often of the form 2 than 1 is a separate matter.

-----

> I don't understand. Who is supposed to be the one doing that change?

Think of it as a TODO tracking mechanism. Maintainers for a platform (as oppose to the package) might think some packages ought to work on their platform, so they can do this change.
