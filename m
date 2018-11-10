From: "cpreh" <cpreh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-install fails because of empty sandbox path
Date: Sat, 10 Nov 2018 13:20:05 +0000
Message-ID: <50167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50167
X-GitHub-Login: cpreh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently trying to install nixos from another Linux distribution following this guide:
https://nixos.org/nixos/manual/index.html#sec-installation-installing
Step 5, nixos-install, fails because it tries to stat "" (the empty path). After some debugging I found out that in DerivationGoal::startBuilder() it ends up with "/bin/sh=" in settings.sandboxPaths which ends up putting ("/bin/sh","") in dirsInChroot which then leads to the previously mentioned stat call on "".

Please tell me which information you need about my system and what I could try to further pinpoint the problem.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50167
