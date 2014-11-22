From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nvidia drivers update
Date: Sat, 22 Nov 2014 16:31:05 +0000
Message-ID: <5070.c64085815@nixpkgs.nixlore.dev>
In-Reply-To: <5070@nixpkgs.nixlore.dev>
References: <5070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5070#issuecomment-64085815
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure where you're getting this from. Look at the announcements one more time:

Format: Driver branch, branch name, month of release of "newly added drivers" (example chip I looked up release date of)
340.xx, LTS, March (840A)
343.xx, "stable", September (980)
346.xx, beta, October (980M)(long-lived branch release)

I see the argument for going with what I called "stable" and dropping what Nvidia calls "long-lived branch release". However, as I said, that leaves people with newer hardware out. Concrete example: if we go with "stable" now and don't offer beta as an option,  someone who has a laptop with a 980M chip will be forced to use the VESA driver.

"Newest stable release (regardless of long/short)" is a terrible policy. That's the equivalent of saying saying "You're still running kernel 3.17.3? Well, 3.10.61 came out TODAY, and since both are stable, looks like we're gonna 'upgrade' you to the _newest_ release!" This all is assuming you meant newest == "most recent" != "highest version number". Else, please disregard this paragraph.

What is the actual method of distinguishing between release and unstable? I.e. how do adjust the nix expressions to apply only in a certain branch?
