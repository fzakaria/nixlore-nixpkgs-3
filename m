From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Improved makeOverridable
Date: Tue, 22 Aug 2017 21:14:16 +0000
Message-ID: <27319.c324153594@nixpkgs.nixlore.dev>
In-Reply-To: <27319@nixpkgs.nixlore.dev>
References: <27319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27319#issuecomment-324153594
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While you are correct that this is where the problem lies, I should point out that the symptoms of breakage are a little different than you've described.
> [...]
> Namely, the former line will simply fail [...]

Right, exactly. That's why I said "the best you could get [...]" in my comment, but I probably should have explicitly pointed out that this use case will currently throw before it could even get that far.

> [...] and the latter will work "correctly."

Hm... Right, I think all uses of `makeExtensible` might allow for `override` followed by `extend` in a way that works correctly (without scare quotes), though not the reverse. Too busy at the moment to test that.
