From: "muradu" <muradu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] eclipse: modularized buildEclipse
Date: Sat, 07 Nov 2015 00:03:57 +0000
Message-ID: <10852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10852
X-GitHub-Login: muradu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I modularized the Eclipse packages so that custom versions can easily be defined in, say, _~/.nixpkgs/config.nix_. I also added the latest version of the SDK (4.5.1) since that was my original requirement anyway.

I tried to do this in the most obviously equivalent way I could think of.

I **did not** change the _eclipse-platform_ version or even add the 4.5.1 platform release. Perhaps we should provide different versions like we do for the SDK. Something like:
-  rename _eclipse-platform_ to _eclipse_platform_45_
- add  _eclipse_platform_451_

But, I am unsure of the proper protocol and etiquette for renaming derivations, and I suspect that may be too much for this pull request.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10852
base-commit: 080420676bdda83806aa095e59fb4d81786781c2
