From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS-only packages in nixpkgs
Date: Wed, 24 Feb 2016 00:07:13 +0000
Message-ID: <13402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13402
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Problem

From a discussion in #11592:

Some packages in nixpkgs are tied to their specific NixOS module or some paths only available on NixOS. nixpkgs should however also be usable on other operating systems and Linux distributions.

This has different reasons. For instance the person that packaged it could just not have had the time do it properly but in other cases like Gitlab where there are hardwired paths where write access is need to modify or add files in the code which need to be patched to point to general locations for which there is IMHO no real convention where to put it. As patching those paths deviates from upstream documentation there is no way for users of `nix-env` to inspect and find out about those paths for editing configuration or putting application state or caches.
### Proposed solution

I propose adding a new boolean `meta` attribute called e.g. `onlynixos` (looks awful, other options welcome!) so that these packages raise an error when trying to use them on non-NixOS systems.
### Open Questions

Is there a way to determine if the package is used on a NixOS system or is this maybe an information that can only be obtained from nix itself?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13402
