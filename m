From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (WIP) matrix-synapse: 0.31.2 -> 0.33.0
Date: Thu, 02 Aug 2018 03:05:07 +0000
Message-ID: <43889.c409790889@nixpkgs.nixlore.dev>
In-Reply-To: <43889@nixpkgs.nixlore.dev>
References: <43889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43889#issuecomment-409790889
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, so, trying to evaluate this change against https://groups.google.com/forum/#!topic/nix-devel/3KxPNwxDV9E : 

> - Certainly all security patches which aren't major updates.  If a
security patch is a major upgrade, try and find minor updates or patches
for our current version which fix the same vulnerability.  Apply the
major update to master or staging, and the minor one to stable. 

The upstream synapse team considers 0.32.0 as being a security update, because it adds the possibility of black/whitelisting servers, and for that it needs every participating server to be v0.32.0+. I, personally, do not consider this as a security vulnerability.

However, matrix-org/synapse#3470 looks like a DoS to me, merged in 0.32.0 too. And https://github.com/matrix-org/synapse/pull/3546 (merged in 0.33.0) appears to be something that might have legal consequences, IIUC and it means GDPR-erasure wasn't actually well-handled. (unsure for both of these, though)

So we'd have to either update or somehow backport these PRs into 0.31.2.

> - Any updates when the current version on stable is broken.  A key
example of this is Spotify, who regularly breaks their old versions. 

This is something I've experimented with synapse, while @Ralith appears not to. Unsure what the correct behaviour is in this case, but I'd consider that synapse being declared unstable by the maintaining team would be a hint that this is likely to be true for synapse.

> - Extremely security-sensitive software, in particular Chrome, Chromium,
Firefox, Thunderbird, and of course kernel minor bumps. 

Not the case here.

> - Bugfix-only updates (minor, maintenance).  Generally be cautious about
these.  Backporting is optional if the fixes don't seem important; we
don't want to risk breakage if there's little to gain. 

Not the case here.

> - Optionally, new package additions, as that won't break anything. 

Not the case here.

------

FTR, debian has 0.33.0 in testing (but no matrix-synapse in any stable version). Fedora 28 has 0.31.2, last updated 2 months ago. I think the notable fact though is that [they have upgraded from 0.27.3 to 0.31.2](https://us11.proxysite.com/process.php?d=sIHmbqYvSo%2BA0m9lFEXfwozRReC1nDMfdbtiOnYmZR3XCbPWkiny86wxZaHy590C7KMeG7iwEj9zEbUj&b=1) (sorry for the web proxy link, pkgs.fedoraproject.org appears to use an invalid certificate with HSTS from here) during the lifecycle of Fedora 28.

I have checked only Debian and Fedora.

Overall, I personally think the level of stability expected from nixos-stable should be roughly equivalent to the level of stability expected from fedora, given the similar release cycle. And so I'd tend to think that this can make it into stable.

That said, I feel like the above instructions miss something that would be interesting for synapse: the behaviour to follow when upstream declares a package unstable.
 * Should we try to make it stable by backporting all (bug and) security fixes ourselves? Upside: stable. Downside: very time-consuming.
 * Should we just accept that upstream is unstable and propagate potentially-breaking updates into nixos-stable? Upside: much less time-consuming. Downside: potentially breaks stable-channel users' workflow.

For the record, (IIRC it was a bit before 18.03 branch-off) I already had an issue with :matrix.org refusing to talk to synapse, with no logs from my side and no issues with another HS I have access to. When asking on matrix's channel if they had any idea why that would be the case, I was asked my synapse version. When answering (was that 0.24? something like that?), I have been answered “that's ancient, just update, we'll bother trying to look into our logs if it still doesn't work with the latest release” (not exact quotation, but the idea was that).

Overall I think this means there are bugs in synapse even the development team has no idea how they came in (I've been told they never knowingly broke backwards-compatibility), and even for a bug with 0.31.2 they first want bug-reporters to upgrade to the latest version before looking into their logs (and as their HS is the only one causing the issue…)

This little rant being done (for the purpose of showing that a non-updated synapse is likely at least as hard to handle as an update to synapse), I overall think that for synapse, we should backport this update, because not updating appears to be enough to break stuff with synapse. But I'll ask https://github.com/NixOS/rfcs/pull/29 for more general instructions about backporting updates to declared-unstable-by-upstream software :)
