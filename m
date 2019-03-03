From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Usability: warn about nonexistent phases
Date: Sun, 03 Mar 2019 16:18:42 +0000
Message-ID: <56785.c469037957@nixpkgs.nixlore.dev>
In-Reply-To: <56785@nixpkgs.nixlore.dev>
References: <56785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56785#issuecomment-469037957
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I understood that. Do you mean things should "consume" / mark their attributes as touched, and if something is left unused at the end, then complain? This would probably be very noisy? ~~I think things like that happen all the time in nixpkgs. (?)~~

I just learned about `nix show-derivation <.drv or out path here>`, which might provide some things to look at. Also what about, say, environment variables that just get passed through but are possibly meaningful to the result program? (maybe this is what you meant by your env things, but I didn't get that part. Maybe I need to reread again.

This general problem also has a slippery slope problem if we look at unconsumed arguments/attributes in general.

For starters, (since I see a way forward in this one specific case) I'm mainly wondering about if my "string search in builder.sh" hack would be okayish in the interim for this specific issue. With respect to needing to supress warnings, you generally wouldn't need to, because if a builder uses a phase like 'patchPhase', you can find the string in the builder. If it does for some reason  need to be supressed you can just add something like `#This comment supresses the warning for patchPhase`. If there's some kind of metaprogramming going on where you cant name the phases beforehand....well..I don't know. Override the warning mechanism? (I'm not sure how this could ever come up but don't let a failure of my imagination proscribe this.)

For the more general problem, it sounds like something that should have some existing issues to link here?
