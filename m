From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pgsidekick: init at unstable-2014-11-23
Date: Fri, 22 Nov 2019 11:55:25 +0000
Message-ID: <73720.c557504484@nixpkgs.nixlore.dev>
In-Reply-To: <73720@nixpkgs.nixlore.dev>
References: <73720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73720#issuecomment-557504484
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The package looks simple enough. I appreciate the test, though I'm not sure what the policy on having tests for applications is... I'm under the impression that usually we don't have tests for applications unless we have specific reasons to do so... I bet @worldofpeace would know the answer to that smile
> > Maybe @danbst, being one of our resident `postgres` experts, could give this PR a quick look over, but I think after we hear back on the testyou might just drop it (or keep it?) and we're good to go.
> > BTW if you end up keeping the test you'll need to add the test to the list of all tests so our bot can run it.
> 
> A test is useful at the discretion of the maintainer. So I think if the maintainer has put the effort to have some sort of testing, +1 to them. It'd make verifying the installation of the utilities much easier.
> It's true the imperative vm tests are pretty expensive for applications, but in this case you can't verify the function without a postgresql service.
> 
> It's also not the only test for applications we have
> 
>     * https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/signal-desktop.nix
> 
>     * https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/firefox.nix
> 
> 
> Something like #36842 would be better for this though.
> (but in this instance it does need a nixos service anyway).

Then again, this repo hasn't been touched since it was published. So the test wouldn't be useful for verifying updates, just continued function with our other build expressions (because they will change).
