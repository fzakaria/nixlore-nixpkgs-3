From: "mboes" <mboes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pass username and password to nix-prefetch-git
Date: Sun, 07 Feb 2016 14:06:07 +0000
Message-ID: <2427.c181020777@nixpkgs.nixlore.dev>
In-Reply-To: <2427@nixpkgs.nixlore.dev>
References: <2427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2427#issuecomment-181020777
X-GitHub-Login: mboes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the root problem is that the ssh agent checks to see which user is contacting it for security, and rejects any abnormal users

@cleverca22 OK. Sounds insoluble?

Come to think of it I have yet to see a good use case for `fetchgitPrivate`. Handing over one's SSH private keys to a "foreign" build user sounds like a risky proposition. Even just copying it anywhere else than the canonical location means there's now two locations to remember to keep secure, rather than one. The alternative is to ask the user to checkout the Git repo manually, then point to it via a local path. This should work for most use cases and doesn't pose any particular security risk.

@fxfactorial @linquize so I would recommend the following: if your nix expression is stored in a git repo, add the remote private repo that you want to check out as a submodule, checked out in a known location of the parent repo. Then, you can have your nix expression point to the location of the checkout.

That said, while `fetchgitPrivate` sounds to me like the wrong approach, having the ability to use `nix-prefetch-git` + `fetchgit` instead of a submodule sounds like a reasonable feature request. The difference is, conceivable `nix-prefetch-git` could be made to perform the checkout part under the identity of the local user, not one of Nix's build users.
