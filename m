From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: add option to restrict process information to process owners
Date: Fri, 01 Apr 2016 16:54:50 +0000
Message-ID: <14372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14372
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is intended as a conversation starter. This may be either too trivial (the code:boilerplate ratio is ridiculous) or cause too much potential breakage, but I find it to be a nifty option nonetheless, making it more discoverable would be a good thing, IMO.

I have used process information hiding on my desktop for years without problems; I believe it is safe to enable it for typical desktop installations, but have left it disabled by default, as I'm sure it breaks _SOME_ workflow out there (that's the only reason for even making this a module instead of just setting it unconditionally in the stage-2 init).

If the general idea is accepted, I would also add an option to specify a gid that is exempt from the hidepid restriction. This module would then provide a more user-friendly alternative to the severe /proc hardening offered by grsecurity.

Note that this implementation is only a rough draft, I would have to test it properly before it'd be considerd ready.

Thoughts?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14372
base-commit: 496a36980540390ac47e59310b3d73d516a531a2
