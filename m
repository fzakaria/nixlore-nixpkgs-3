From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do we avoid issue & PR rot? (was: [Nix-dev] Too many open issues)
Date: Mon, 01 Aug 2016 12:31:15 +0000
Message-ID: <17407.c236567718@nixpkgs.nixlore.dev>
In-Reply-To: <17407@nixpkgs.nixlore.dev>
References: <17407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17407#issuecomment-236567718
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The real issue is lack of testing coverage. If all combinations were automatically tested, we wouldn't need so much time per PR.
> 
> It would be amazing if nix contributors could invoke Hydra inside a PR by comment something like @Hydra, build this + release tests + testXYZ1 + testXYZ2 with Hydra responding with a URL containing the queued builds, the closure of what needs to get rebuilt, and the test results.

I agree that better tooling (shouldn’t hydra integration into Github have been there months ago) would go a long way in making PRs easier. But until that I can’t see how we could do C4 without horribly breaking master a lot of times.

> CI is an important part of C4 as it allows us to identify wrong patches. There are two ways to deal with correct patches that wont pass CI. First ask contributer to fix. Second if contributer does not respond revert which is like two clicks with github. Out of experience I can say that the second option hardly ever occurs.

Since we don’t have **any** CI for PRs at the moment (Travis doesn’t work, nope), this won’t work. But of course it _is_ possible.
