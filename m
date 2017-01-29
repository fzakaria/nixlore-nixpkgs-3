From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (Optionally) Disable PaX SOFTMODE and PT_PAX
Date: Sun, 29 Jan 2017 14:41:00 +0000
Message-ID: <22253.c275917952@nixpkgs.nixlore.dev>
In-Reply-To: <22253@nixpkgs.nixlore.dev>
References: <22253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22253#issuecomment-275917952
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our needs are different than gentoo's. We *need* ELF markings for stuff in the store, but taking away the ability to set flags via xattrs is too severe, as it's a good feature for people who need it for out-of-store stuff, where modifying binaries might not be feasible or desirable (e.g., for games). It's pretty clear that per-executable PaX flags set by `paxmark` are respected even if xattrs remain unset; as far as I can tell, the problem is setting conflicting flags for the same executable. Conflicts are unlikely to occur for in-store stuff (impossible on a properly configured system); for out-of-store stuff I expect xattrs will be used exclusively, so no conflicts should occur there either.

Regarding PaX softmode, it's a good feature to have, IMO, and it is disabled by default and requires super user rights. I consider it a convenience for just getting stuff to work in a hurry. If the adversary is able to toggle arbitrary sysctls, you've already lost (in any case, `mprotect()` hardening on `ls` is likely not what's going to stop the adversary at that point). Note also that per-executable PaX hardening typically gets disabled for stuff that could benefit the most from it, anyway, like firefox, so it's not like you're that much worse off even with softmode enabled.

Please be mindful that the NixOS module is unsuitable for high security deployments, as explained in the manual, which also explains how to use custom configs.
