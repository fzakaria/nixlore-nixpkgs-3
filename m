From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] java: set an additional JAVA_HOME per major version
Date: Mon, 20 Apr 2020 13:16:24 +0000
Message-ID: <76699.c616545912@nixpkgs.nixlore.dev>
In-Reply-To: <76699@nixpkgs.nixlore.dev>
References: <76699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76699#issuecomment-616545912
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If you introduce JAVA_?_HOME into nix derivations, then you create another de-facto standard only for nixpkgs
> 
> I agree that's not great, though https://www.google.com/search?client=firefox-b-d&q=JAVA_8_HOME suggests it's already not entirely unheard of.
> 
> It's exotic, though, I agree - if there were some more widely used approach that would certainly be my preference.
>
> > Or is there any formal/generally accepted standard for handling multiple JDKs in one build?
>
> Not as far as I know.

Then why should the Nix community standardize it? This would also need to be documented and enforced.

From the google search, my impression is that most of the time people set `JAVA_HOME` to `$JAVA_?_HOME` to switch between java versions. With nix builds, nix-shell or lorri(+direnv) it is easy to select the right JDK.

For your use case, @raboof (multiple JDKs at once): If there are the `JAVA_?_HOME`s then you still need to tell your build to use them. So you need to be explicit again. What is the benefit from having a part of this abstracted in nixpkgs when a part of this is still needed in each build?
You can always set `JAVA_?_HOME` in any derivation that needs it.

Is this use case very common? Or is your proposal an abstraction of multiple use cases? Are there others than this which would benefit from your proposal?

Furthermore, why do you only assign `JAVA_?_HOME`s for major releases? What if a build needs, say, openjdk8 from nixos-19.03, zulu8, openjdk12 and oraclejdk12? Is there a canonical way of naming the additional `JAVA_?_HOME`s? Or how does nix decide which `JAVA_{8,12}_HOME` to choose? This is already a mess with `JAVA_HOME` depending on the order of evaluation of `buildInputs`, which isn't specified AFAIK. The solution I see is: Always have at most one JDK in `buildInputs` and be explicit about everything else.
