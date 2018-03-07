From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 18.03 Zero Hydra Failures (generic + x86_64-linux)
Date: Wed, 07 Mar 2018 21:51:31 +0000
Message-ID: <36453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36453
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's make Impala the best release so far! :car: :deer:

We have: [the main jobset](https://hydra.nixos.org/jobset/nixos/release-18.03) starting around 1.5k failures, [x86_64-darwin](https://hydra.nixos.org/jobset/nixpkgs/nixpkgs-18.03-darwin) around 0.9k, and the newbie [aarch64-linux](https://hydra.nixos.org/jobset/nixos/release-18.03-aarch64) lagging behind near 4k.  The numbers seem large, but one package may kill very many jobs...

### Steps to repeat
- Choose some package from those that fail on Hydra.  Hurry before the good ones have been taken!
- Find a fix.  That may mean simply restricting `meta.platforms`, in case the package inherently doesn't support what it has in there ATM.
- Typically the package was broken on master already.  You can verify that on Hydra - example URL: https://hydra.nixos.org/job/nixpkgs/trunk/bash.x86_64-linux  In that case base the fix on master and request backporting in the description of the pull request.
- Ping this issue from the PR, e.g. /cc ZHF #36453.  Do this also if you have some WIP.  Alternatively you may just post a note in this issue.  If the breakage is specific to darwin #36454 or aarch64 #32326, mention the respective issue instead.

The remaining packages will be marked as broken before the release (on the failing platforms), i.e. at the end of March.  /cc @NixOS/nixpkgs-committers, but **everyone** can fix the stuff.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36453
