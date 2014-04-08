From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add grsecurity module (RFC)
Date: Tue, 08 Apr 2014 11:59:54 +0000
Message-ID: <1875.c39839384@nixpkgs.nixlore.dev>
In-Reply-To: <1875@nixpkgs.nixlore.dev>
References: <1875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1875#issuecomment-39839384
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just took another look at your latest changes and I think it looks good :+1:
But again, I don't know whether the sysctl and kernel changes are the way to go or not.

BTW, not sure what's up with the all the Haskell and the musl commits...

Regarding the comments above, here's what I think:
- +1 to being able to optionally select a minimal kernel config (but I wouldn't want that to block this PR from being merged).
- I agree with @thoughtpolice that kernel updates should go into NixOS's stable branch, at least for the default kernel (which looks like it will be 3.12) and for grsec's kernel branches ('stable' patch for sure, and I would say 'testing' too, at least for as long as it's feasible). Otherwise users will be running out-of-date kernels with security flaws.
- I think that ideally, NixOS should ship with good default gradm/RBAC policies for the packages it supports, adjusted to the user's configuration.nix options (e.g., similar to how the 'transmission' NixOS service has its own personalized AppArmor policy, but using a gradm/RBAC policy instead and expand it to more services/packages). But I agree with @thoughtpolice and @shlevy that until this is feasible, there should be a way to 'learn' the policy and later declaratively specify the learned policy in configuration.nix. However, I wouldn't expect the lack of this feature to block this PR from being merged, as I think this PR is already very useful as it is (i.e. without support for RBAC policies), and we can incrementally improve it over time to first add support for learning and setting a global RBAC policy, and later to make NixOS come with a good set of default RBAC policies for the services/packages it supports.
