From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Don't fail on haskell configure warning
Date: Sat, 15 Dec 2018 10:21:12 +0000
Message-ID: <51971.c447557371@nixpkgs.nixlore.dev>
In-Reply-To: <51971@nixpkgs.nixlore.dev>
References: <51971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51971#issuecomment-447557371
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why should nixpkgs be opinionated here at all?

Executables that link multiple, mutually incompatible versions of their dependencies are wasteful and, more importantly, dangerous. Now, there's a chance that such an executable is going to work fine, but there's also a chance that it's going to misbehave or crash at run-time. And if it does, then those errors are extremely hard to debug. I am not aware of a single distribution that exposes its users to that kind of risk. 

> I have a package that builds just fine with the normal build tools/build system of my language/ecosystem, why is nixpkgs telling me it's wrong if it's not breaking any Nix invariants?

Your package does *not* build fine. Your build system prints a big, fat warning telling you that you are doing something that it thinks is a bad idea. Furthermore, if you'll try to run the same build with `cabal new-build`, then you'll find that the tool outright refuses to run that build at all.

It is mind boggling to me that you don't mind exposing our users to that kind of risk.


> We've never had that bar and it's fundamentally impossible. No language is free of potentially confusing runtime behavior and nothing Nix can do will fix that.

What are you talking about? The bar is "we don't distribute binaries that link inconsistent versions of their dependencies". That quality standard has existed forever, and it's enforced by the very configure-time check that you apparently wish to drop. What can i tell you? If you want a loaded gun pointed at your foot, then please go ahead and do it. But please don't make Nixpkgs point that gun at all the feet of all its users, too, just because you personally happen to enjoy that kind of situation. 

> 1. I can `show` from one program and `read` it into another, which could be running mismatched versions. If we could prohibit that in nixpkgs, would you?

Why are we talking about this hypothetical situation? What does this have to do with anything? Nixpkgs *can* detect builds that link multiple inconsistent versions of their dependencies and it *does* prohibit those kinds of builds from succeeding. 

> 2. I can `show` a `Foo` and try to read it into a `Bar`. If we could prohibit that in nixpkgs, would you?
> 
> 3. I can `show` a `Foo.A` and try to read it into a `Bar.A`. If we could prohibit that in nixpkgs, would you?
>
> 4. I can `show` a `Foo.A` from package `foo` and try to read it into a `Foo.A` from package `bar`. If we could prohibit that in nixpkgs, would you? 

Honestly, I don't see how this is relevant for this PR. `read (show (a::Foo)) :: Bar` could be perfectly legitimate code for all I know. That depends entirely on the definitions of `Foo` and `Bar`. Why are we talking about that stuff? I feel like are wasting my time lightening up smoke screens and discussing straw mans.

> If you're fine with 1-4, all of which our generic builder allow without a blink, why is it suddenly a problem now?

(1) to (4) are hypothetical problems that you've made up and which are not the subject of this PR. The subject of this PR is that you want to remove a check which detects inconsistent build configurations. There is no relationship between (1) to (4) and this PR. Your argument here is: "Since you cannot detect my made up issues (1) to (4), why should we bother detecting inconsistent builds, which we *can* detect and *have been* detecting for years?" That is not a very convincing argument. The technical term is "non sequitur".

> If you're not comfortable having an opinion, why are you pushing back against those who do, especially when we can back it up?

Nutritionists from all over the world ague about the perfect diet. Should we eat sugar? Or rather not? How much fat is healthy? And so on and so forth. Now, if someone comes to me asks me what my opinion on this matter is, then I'll say that I don't have an opinion because I am not a nutritionist. I don't know enough about the subject to talk about it with any kind of authority. 

However, when my 4 year old daughter comes to me and suggests that she wants to eat nothing but chocolate, then I'll push back on that idea because clearly my opinion -- which is naive and uninformed -- is still a hell of a lot more informed than hers.

> I _do_ know for sure that this is safe: [...]

Ab, lbh qba'g. Lbh qba'g haqrefgnaq gur vzcyvpngvbaf bs gur punatr lbh ner cebcbfvat. Lbh qba'g haqrefgnaq gur pbafrdhraprf guvf punatr jvyy unir sbe bhe hfref, naq lbh frrz bqqyl qvfvagrerfgrq va svaqvat bhg jung gurl ner. Lbh unir snyyra va ybir jvgu n arj srngher naq abj lbh'yy fnl nalguvat naq qb nalguvat gb znxr vg unccra jvgubhg pbafvqrevat gur vzcyvpngvbaf sbe bgure crbcyr.

> Are you uninterested in supporting [our use case]?

What we could do is to make the consistency check configurable, i.e. we could add an argument to the generic builder, like `allowInconsistentDependencies`, that disables the configure-time check for that particular build, but defaults to `false` for everyone who doesn't set it otherwise explicitly.
