From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Improved makeOverridable
Date: Mon, 24 Jul 2017 01:41:50 +0000
Message-ID: <27319.c317299312@nixpkgs.nixlore.dev>
In-Reply-To: <27319@nixpkgs.nixlore.dev>
References: <27319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27319#issuecomment-317299312
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is no issue for using override in Nixpkgs, only in the Haskell packages because it is using these extend functions within Nixpkgs.

It should be noted that it's *more* than just Haskell packages that support extend: this also applies to Erlang and Kernel packages. For all three of the above, `override` and `extend` don't compose at the moment. It's really unintuitive, tricky behavior and we ought to fix it.

I agree with @ElvishJerricco's conclusion that `override` and `extend` need to be unified in such a way that one doesn't clobber the other.

> There is no such thing as outer / inner fix-point, except added in these patches.

That's true. However, I'm not convinced that adherence to existing architecture is a persuasive argument against a change set.

Here's my thinking:

1. The API exposed (the `override`, `extend` and `overridePackage` functions)  isn't controversial; `override` and `extend` should compose. Additionally, `overridePackage` provides a means of extending while *also* referring to the original inputs, which is presently sorely lacking.
2. It's quite possible that some things could be cleaned-up and/or made simpler, but I haven't seen any concrete suggestions. Assuming we're in agreement on the preceding point, I think we should merge what @ElvishJerricco has developed thus far, and an API compatible refactoring can take place if/when someone has the appropriate insight to do so.

If you disagree with either points, @nbp, I'd appreciate your feedback.

I'm all for merging this, and would do so myself, but I would like to first see more approval. In part because I don't want anyone to feel like I'm steamrolling them, and also in part because I'm open to being persuaded away from my present stance on this PR.
