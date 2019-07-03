From: "dkg" <dkg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [19.03] gnupg: change default keyserver to non-SKS
Date: Wed, 03 Jul 2019 16:17:21 +0000
Message-ID: <63964.c508160735@nixpkgs.nixlore.dev>
In-Reply-To: <63964@nixpkgs.nixlore.dev>
References: <63964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63964#issuecomment-508160735
X-GitHub-Login: dkg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * The content base of keys.openpgp.org is running from a dump of sks-keyservers.org, which therefore doesn't include the latest additions

agreed.   please [help make progress on fixing this](https://gitlab.com/hagrid-keyserver/hagrid/issues/113)

> * UIDs are stripped and only verified UIDs are downloadable, which means human usage becomes really really weird (eg. I guess it makes for a broken enigmail UI for all but the 2k verified email addresses, in addition to the no-WoT issue meaning no key would ever show as validated except the ones that had been downloaded before this change)

What human usage are you concerned about?  The current human usage i'm seeing is that people are finding themselves locked out of their e-mail programs because "mail.app crashes" (probably not relevant for nixos) or "thunderbird is unresponsive" or "sending mail takes forever".  I've even heard of people deleting their mail stores to try to debug this problem.

> * The issue has been known and discussed for years. For instance, I have references to `trollwot` since early 2016 in my inbox from [gnupg-users@gnupg.org](mailto:gnupg-users@gnupg.org) (and my email archives from before late 2015 are not easily searchable)

[trollwot's git repo](https://github.com/micahflee/trollwot) dates to 2013.  the fact that it is not recent does not mean it is not serious.  The time to deal with it as a low-urgency fix was 2013, and we as a community failed to do that.  Now that it is actively being exploited it is indeed a high-urgency situation. 

> * The impact of the denial-of-service is that gnupg is going to basically fail every time it attempts to use the key, which is going to be pretty often though not always

gpg also fails when you are using other keys, or even when you are just trying to list the set of keys in your keyring.  please see [upstream performance reports](https://dev.gnupg.org/T4592).

> * Deleting the affected key(s) (currently 3 known ones) from the keyring and re-importing them from a known-good source, or

There are definitely more than 3 keys currently flooded (i know of 6 currently) and it is trivial for anyone to flood all of them.

> * It directly affects a handful of human people (3 as far as I know, right now), which are therefore naturally emotionally affected

As someone whose certificate was flooded, I am indeed emotionally affected.  I [wrote about the emotional effect](https://dkg.fifthhorseman.net/blog/community-impact-openpgp-cert-flooding.html).  But the people whose keyrings contain the flooded certs are the ones who are *directly* affected, not just the people to whom those certificates belong.  Any keyring that contains the certs become unusable.

> So, with all of the above facts now known, my opinion is that this issue is not actually that bad. And that, actually, the fix would, for the stable channel, cause more damage (by breaking all scripts that rely on talking to keyservers and/or using the WoT) than the initial issue causes damage.

If those scripts are currently used in any critical systems, those scripts are subject to breakage by an arbitrary attacker at any time, and once flooded, the attack will be persistent because even deleting the known key from the keyring can take 15 minutes or more on flooded installations.  A clean break that avoids permanent ingestion of flooded certificates seems healthier to me, though I can understand seeing it the other way around too.

> On the other hand, turning on `import-clean` still has a small likelihood of breaking scripts, and does not protect against targeted attacks. But it does protect against non-targeted attacks, and its likelihood of breaking scripts stays really low.

I agree that enabling import-clean by default is a reasonable step to take.  I've [suggested it to upstream](https://dev.gnupg.org/T4607) too.  In general, please consider pushing your own recommendations upstream rather than keeping them local to NixOS.

>   2. Send out a security advisory telling people that we are not forcing this change upon them for the above-mentioned backwards-incompatibility reasons, but that they should fix their systems and either set their keyserver manually or use the patched GnuPG that would be available under another attribute name if they have multiple users and want to generically change the default

Encouraging people to create custom configuration files that will linger long after they have forgotten about the problem doesn't seem like a great idea.  I don't understand NixOS' "attribute names" so i can't comment on that part.
