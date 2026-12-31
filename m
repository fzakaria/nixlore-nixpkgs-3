From: "kclejeune" <kclejeune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: restore devenv and cachix as channel blockers
Date: Thu, 31 Dec 2026 00:45:35 +0000
Message-ID: <609195.c8239693109@nixpkgs.nixlore.dev>
In-Reply-To: <609195@nixpkgs.nixlore.dev>
References: <609195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609195#issuecomment-8239693109
X-GitHub-Login: kclejeune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231004535.iC4oG9CuuM5HM8JrmYZI46LglOB6OlCwbrpXFHeK-WY@z>

> > 1. opened [release.nix: clean up channel blockers and add reasons](https://github.com/NixOS/nixpkgs/pull/588573/changes/2733a44bbd5bc983da21111a37d9c8689778c0fa)
> > 2. took no real feedback, nor did you provide time to address feedback even if there had been any, and provided no reasons for the removal of `devenv`?
> 
> As far as i can see, feedback was given and addressed.
> 

sorry, where? you can't just say this with no citation.

> > 5. notably, you also left programs like `audacity` in the blocking changeset, despite `devenv` affecting a considerably larger portion of the target NixOS audience than a program like `audacity`
> 
> Please see the code comment right above it. It is a stable choice to ensure Qt builds. Same goes for Inkscape for GTK.
> 

Sure, how do you ensure that these selections are anything other than fully arbitrary? `devenv` has pretty significant market capture. It's spreading `nix` to communities that would otherwise never bother to use it due to excessive complexity. This is less about whatever justification you have for including some other packages and more about why it felt reasonable to arbitrarily ship a quiet, breaking change to drop `devenv`, as a part of what is a supposedly stable release?

> > 3. you...seemingly also the removal of `cachix`, which is one of the primary public free caching mechanisms within the entire nixOS community
> > 4. denied restoring `devenv` based on...seemingly nothing? grounded in current NixOS governance / nixpkgs maintenance policies?
> > 
> > (...)
> > 6. ignored the fact that `devenv` is a real project with a non-trivial number of active users, who will _very much notice_ if the project breaks, which will reflect poorly on `nix` and nixpkgs, rather than `devenv` itself?
> 
> Reasons why they didn't and don't belong are given aplenty here.
> 

please link to those reasons? why weren't they in the *original* PR? perhaps I'm especially stupid, but they are *not* immediately evident to me here, as an avid user. perhaps you can consider me one of your "average" users that you should try to target while preparing something like a stable NixOS release.

> > respectfully, what is going through your head right now? do you _want_ users who trust your package set? and your releases? and if so...what on earth are you thinking?
> 
> IMO prepending "respectfully" doesn't excuse such statements
> 

IMO, prepending "respectfully" is immaterial to the sentiment that I'm trying to convey? I'm not here to start fights; I'm here to understand the rationale for behavior that I'm seeing in a community that I care deeply about. 

> YSK that Domen has a record of misconduct which is well documented here: [NixOS/nixpkgs-committers#162](https://github.com/NixOS/nixpkgs-committers/pull/162)

That's lovely. does `nix-community` still use cachix? because as far as I'm aware, they (and most other organizations I'm aware of) still do. @domenkozar's record means little to me when he's providing a valuable utility to the broader nix community. Moreover, we voluntarily include packages from a variety of sources that condone ethically horrifying behavior, including but not limited to chromium/google-chrome?

This onion digs pretty deep, and a github PR thread seems far from the place to deal with it.
