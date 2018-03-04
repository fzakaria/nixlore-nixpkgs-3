From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Replace `assert` with `meta.broken`
Date: Sun, 04 Mar 2018 16:39:27 +0000
Message-ID: <36229.c370243127@nixpkgs.nixlore.dev>
In-Reply-To: <36229@nixpkgs.nixlore.dev>
References: <36229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36229#issuecomment-370243127
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> Well, Lisp gives you dumping the code, but not proper partial evaluation…
>But `eval` for LISP is 15 lines of LISP, so you can just write another interpreter right there... It will be slow, though.

But Guile isn't LISP 1.5, it's larger and more complicated. But yes, you can go quite far; although it is enough for a parser to be available inside the language — Julia would be fine as well.

>> In the current style I can still pass `null`. Of course, with `required` I can pass something with an empty `outPath`…
>Fine. I see you want things to be dirty sometimes, I get the usefulness of that. `mkUFDerivation` needs to support `null`s somehow. Will do.

Actually, requiring having `meta` and just allowing an empty `outPath` (up to: literally "") could be a better way. I just want global guarantees, after all (and I am not a SLNOS user and unlikely to migrate to SLNOS as the primary package source), so maybe I want tradeoffs incompatible with yours.

>> I think _our_ value disagreement is mostly that I want to have my LibreOffice from a publically mirrored repository, so I won't simply use SLNOS for everything. Instrumentally, I would also prefer to have the package-database maintenance in Nixpkgs a viable shared resource.
>Wait, do I hear you saying that if I port `mkUFDerivation` just to make LibreOffice build sanely, the upstream will adopt the patchset?

There is my position and then there is overall reaction. And then there is usage for LibreOffice and usage in general.

If it turns out to be saner than now (not a very high bar, but a nontrivial one — it still has to work with the existing upstream build system) — I guess it has a very high probability to get adopted specifically in LibreOffice. Spreading it will still not be feasible. 

I will just say that I am not rejecting a working LO update, whatever the style and merge the PR. I hope that the tolerance level for this specific package is high enough for noone to want to revert.

>True, but if you don't do any legal gymnastics most of the time you get no actual choice except GPL. (And I think it's a good thing.)

«Most of the time» is a measure-dependent notion…

>> Are you saying that adding options/use-flags everywhere more than doubles the effort?
>For packages with a bunch of options/use-flags? Of course. It can be 10x-100x more effort. Look at `ffmpeg` on master. It's so bad that master has _two completely different expressions_ for `ffmpeg-3.4` (`ffmpeg generic`, and `ffmpeg-full`). Options are hard. Hence `mkUFDerivation`.

I think they just default in the opposite direction.

>> What about fuzzing? You just replace «pick the warning» function with «these kinds of problems are just ignored».
>It seems to me that this way you would just push currently explicit structures of possible problems like `meta.broken`, `meta.knownVulnerabilities`, etc into a function arguments. _Some_ kind of modular handling for those things is due, though, I agree. How about replacing those things with `meta.issues` of `{ kind : String, condition = true : Bool, reason : String, ... }` type, e.g.
>
>```
>  meta.issues = [
>    { kind = "broken.won't-build"; condition = x11Support; reason = "x11 support is broken ATM"; }
>    { kind = "broken.won't-work"; condition = pulseaudioSupport; reason = "pulseaudio support is buggy"; }
>    { kind = "vulnerable"; id = "CVE-XXXX-XX-XX-XXXX"; }
>  ];
>```
>
>? "."-separated strings can be made into lists to make it parse less. Common kinds can be made in lib functions like `markBroken condition reason` or whatnot.
>
>Most of the OP seems to be pretty easy with that.

Hm. I like it. Not sure I want to push for such a change before 18.03, though. This «kill all `assert`» thing has the benefit of clearly not being doable quickly, so nobody will try until the release.
