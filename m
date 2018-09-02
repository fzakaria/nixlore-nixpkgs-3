From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 18.09 Zero Hydra Failures
Date: Sun, 02 Sep 2018 22:18:50 +0000
Message-ID: <45960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45960
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![image](https://user-images.githubusercontent.com/132835/44961199-0f25b380-aedb-11e8-98ec-8e09d46a5573.png)

Let's make Jellyfish the best release so far!

We have: [the main jobset](https://hydra.nixos.org/jobset/nixos/release-18.09) starting at **425** failures, [x86_64-darwin](https://hydra.nixos.org/jobset/nixpkgs/nixpkgs-18.09-darwin) at **829**, and [aarch64-linux](https://hydra.nixos.org/jobset/nixos/release-18.09-aarch64) at **~1120**.  The numbers may seem large, but one ~~weird trick~~ appropriate fix may fix many at once.

### How can I help???

- Choose some package from those that fail on Hydra.  Hurry before the good ones have been taken!
- Find a fix.  That may mean simply restricting `meta.platforms`, in case the package inherently doesn't support what it has in there ATM.
- Typically the package was broken on master already.  You can verify that on Hydra - example URL: https://hydra.nixos.org/job/nixpkgs/trunk/bash.x86_64-linux  In that case base the fix on master and request backporting in the description of the pull request.
- Ping this issue from the PR, e.g. /cc ZHF #45960.  Do this also if you have some WIP.  Alternatively you may just post a note in this issue.  If the breakage is specific to darwin #45961 or aarch64 #45962 mention the respective issue instead.

The remaining packages will be marked as broken before the release (on the failing platforms), i.e. at the end of September.  /cc @NixOS/nixpkgs-committers, but **everyone** can help out!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45960
