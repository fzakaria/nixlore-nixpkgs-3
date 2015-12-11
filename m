From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Partial autogeneration of AppArmor profiles?
Date: Fri, 11 Dec 2015 22:56:28 +0000
Message-ID: <11610.c164071535@nixpkgs.nixlore.dev>
In-Reply-To: <11610@nixpkgs.nixlore.dev>
References: <11610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11610#issuecomment-164071535
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrt. manual tweaks, AppArmor profiles are composable, in the sense that you can impose additional restrictions as you please (my understanding is that the final profile is the most restrictive subset of the union of all the rules attached to a given path). 

My opinion is that rules such as "may not execute random shell code at current privilege level" are more important than listing exact store paths of shared libraries that an application loads into memory.

I believe that effort is best spent re-using upstream profiles to the extent possible, adding shims as necessary to account for discrepancies between NixOS and Ubuntu file systems.  As I recall, many
profiles looked to be re-usable with only light patching on our end, but I never pursued it further, so I might be mistaken. Perhaps you'd end up with so much tweaking that you'd basically rewrite everything anyway, but it is worth exploring IMO, given the amount of work (by upstream) that's already gone into defining usable profiles.
