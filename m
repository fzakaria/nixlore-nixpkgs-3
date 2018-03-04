From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Replace `assert` with `meta.broken`
Date: Sun, 04 Mar 2018 16:13:14 +0000
Message-ID: <36229.c370241125@nixpkgs.nixlore.dev>
In-Reply-To: <36229@nixpkgs.nixlore.dev>
References: <36229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36229#issuecomment-370241125
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, Lisp gives you dumping the code, but not proper partial evaluation…

But `eval` for LISP is 15 lines of LISP, so you can just write another interpreter right there... It will be slow, though.

> In the current style I can still pass `null`. Of course, with `required` I can pass something with an empty `outPath`…

Fine. I see you want things to be dirty sometimes, I get the usefulness of that. `mkUFDerivation` needs to support `null`s somehow. Will do.

> I think _our_ value disagreement is mostly that I want to have my LibreOffice from a publically mirrored repository, so I won't simply use SLNOS for everything. Instrumentally, I would also prefer to have the package-database maintenance in Nixpkgs a viable shared resource.

Wait, do I hear you saying that if I port `mkUFDerivation` just to make LibreOffice build sanely, the upstream will adopt the patchset?

> Hey, that's the point that you _do not_ need to change Nixpkgs much, you can just maintain a small list of weird places (outside Nixpkgs mainline).

Fair enough.

> Anyway, the dependencies set a bound on the license, but they don't actually guarantee that the output license is exactly that.

True, but if you don't do any legal gymnastics most of the time you get no actual choice except GPL. (And I think it's a good thing.)

> Sorry, no.

Well, ok, fair enough.

> Are you saying that adding options/use-flags everywhere more than doubles the effort?

For packages with a bunch of options/use-flags? Of course. It can be 10x-100x more effort. Look at `ffmpeg` on master. It's so bad that master has _two completely different expressions_ for `ffmpeg-3.4` (`ffmpeg generic`, and `ffmpeg-full`). Options are hard. Hence `mkUFDerivation`.

> What about fuzzing? You just replace «pick the warning» function with «these kinds of problems are just ignored».

It seems to me that this way you would just push currently explicit structures of possible problems like `meta.broken`, `meta.knownVulnerabilities`, etc into a function arguments. _Some_ kind of modular handling for those things is due, though, I agree. How about replacing those things with `meta.issues` of `{ kind : String, condition = true : Bool, reason : String, ... }` type, e.g.

```
  meta.issues = [
    { kind = "broken.won't-build"; condition = x11Support; reason = "x11 support is broken ATM"; }
    { kind = "broken.won't-work"; condition = pulseaudioSupport; reason = "pulseaudio support is buggy"; }
    { kind = "vulnerable"; id = "CVE-XXXX-XX-XX-XXXX"; }
  ];
```

? "."-separated strings can be made into lists to make it parse less. Common kinds can be made in lib functions like `markBroken condition reason` or whatnot.

Most of the OP seems to be pretty easy with that.
