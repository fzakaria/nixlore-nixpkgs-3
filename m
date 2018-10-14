From: "DIzFer" <DIzFer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] profiles/hardened: Do not limit user namespaces if Nix's sandbox builds are enabled
Date: Sun, 14 Oct 2018 11:10:11 +0000
Message-ID: <48207.c429617644@nixpkgs.nixlore.dev>
In-Reply-To: <48207@nixpkgs.nixlore.dev>
References: <48207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48207#issuecomment-429617644
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the point @fpletz makes about a warning that allows the build to continue is on point in this case. This is one of those circumstances in which user-friendliness is at the opposite end to security...

I think  part of the issue at hand is that the discoverability of the "profiles" feature is poor. Had it a section in the manual, for example, or at least I couldn't find it in a couple of minutes. If you search for "hardened nixos" the first and only truly relevant result is the first one... a link to the source file.

If the discovery mechanism for the profiles were in a better place, we could just update the relevant section in the docs with a note about how these two are incompatible, and that for true hardening one has to disable sandboxing too. Add a paragraph to the release notes, and most users should be fine. In this scenario, silently and _painlessly_ falling back to not disabling userns is fine IMO.

In our current situation, the only documentation appears to be in the comments in the hardening profile. A responsible user might read them, but I didn't, just saw "hardened" in the name, or saw it mentioned when grsec dissapeared, and blindly applied it to my system, ending with it broken.

Given that since 18.09 nix.useSandbox defaults to true, and the aforementioned lack of documentation outside comments, I propose making this actually stop the build and making the user aware that they must either disable nix sandboxing, or reenable userns explicitly, therefore avoiding making a decision with possibly dangerous security implications for a user that is worried enough to be enabling the hardened profile. I will work on this today.

After that, I would like to add a section to the documentation about profiles in general, and with a small summary about each one. But that's for another PR, and another unnecessarily long thinking-aloud session :)
