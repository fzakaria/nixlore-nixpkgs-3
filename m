From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make the Erlang and Java grades optional for Mercury
Date: Sun, 01 Dec 2019 14:37:56 +0000
Message-ID: <74142.c560115631@nixpkgs.nixlore.dev>
In-Reply-To: <74142@nixpkgs.nixlore.dev>
References: <74142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74142#issuecomment-560115631
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1, I made a change like this myself as well as a handful of tweaks to how we build mercury (such as adding a more recent ROTD variant).

In case it's useful, and feel free to take what you like and ignore the rest or ask questions:

* https://github.com/dtzWill/nixpkgs/commits/nixos-dtz/pkgs/development/compilers/mercury (starting with https://github.com/dtzWill/nixpkgs/commit/73993d6c6b51018c3c2767ae7002e2615a445b64#diff-21df3ce5db84cd1eff425f94ad653199 which is relevant :innocent:)
* Current expression producing variants for use elsewhere: https://github.com/dtzWill/nixpkgs/blob/nixos-dtz/pkgs/development/compilers/mercury/default.nix

---

I'm not sure what I have is best, it was written while experimenting with mercury and grades and such so was originally exploratory and what's left is good enough to build the only mercury package I use and hack on, notmuch-bower :).

That said, minor feedback to your proposed four variants: I don't think it's worth enumerating the combinations as top-level attributes, but making their use optional sounds good to me.  I'm unclear what the viability of the erlang or jdk backends is for either 14 or the current direction of mercury development, if you know or have any experience I'm interested.  Mentioning mostly because if it seems they don't work and no one wants them, might be best to just nuke instead of pretending they're supported.  (but dunno).

Hope this helps! Thanks for filling the issue, I think we can likely do better one way or another along the lines you outline!
*
