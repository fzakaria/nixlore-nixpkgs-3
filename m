From: "ryanartecona" <ryanartecona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobjectIntrospection: fix darwin build
Date: Wed, 23 Mar 2016 17:54:23 +0000
Message-ID: <14134.c200465808@nixpkgs.nixlore.dev>
In-Reply-To: <14134@nixpkgs.nixlore.dev>
References: <14134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14134#issuecomment-200465808
X-GitHub-Login: ryanartecona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, great!

I don't _think_ that would explain the failure you saw. My fix for the
gobjectIntrospection package should have changed its derivation hash (on
darwin), which has the effect of changing the derivation hash of every
package which (transiently) depends on it, requiring a rebuild for all of
them. The old, cached Racket which (transiently) depended on the
darwin-broken gobjectIntrospection would have downloaded from the cache
fine, but you wouldn't have been able to build gobjectIntrospection from
source locally. Post-fix, that should stop being a problem.

In short, if you saw a build failure which was fixed by doing a nix-channel
--update but _not_ updating your local nixpkgs checkout, then the build was
pulling expressions from the channel, not your local checkout.

On Wed, Mar 23, 2016 at 1:23 PM, jhrr notifications@github.com wrote:

> @ryanartecona https://github.com/ryanartecona Ah, yes updating the
> channel has sorted it for Racket, excellent.
> 
> I was a bit confused because I do have a local nixpkgs checked out and
> synced and I did succeed earlier in installing a package that was also
> blocked by this otool issue, so I was doubly confused to see it crop up
> again. Is this maybe because the package I successfully installed was not
> in the upstream pre-built cache and so was built from the local source
> definitions, but Racket is cached, hence the channel update now working?
> Maybe I just have my local repo set up incorrectly then and need to attend
> to that.
> 
> Thanks very much indeed though!
> 
> —
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/14134#issuecomment-200450379

## 

Ryan Artecona
