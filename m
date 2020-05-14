From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package updates for maestral
Date: Thu, 14 May 2020 07:53:55 +0000
Message-ID: <87796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87796
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Maestral is already in nixpkgs at v0.6.4, but at this time a new version v1.0.2 is available.
It looks like the update is not completely trivial however.

* The gui has been split off into two new libraries: maestral-qt (for Linux) and maestral-cocoa (for darwin). These are not yet present in nixpkgs.
* The lower bound on the `dropbox` Python library has been raised to 10, and that PR #87315 is stalled because the current 0.6.4 version of maestral doesn't like the new dropbox. So I think they have to be updated in tandem?
* If I switch on the withGui flag for the current package, the build aborts because makeQtWrapper is missing.

@peterhoeg I can take a poke at this at some point, but I would probably need some help. Also, what is the policy on updating multiple packages together?

**Metadata**

* homepage URL: https://github.com/SamSchott/maestral
* source URL:
* license: mit
* platforms: unix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87796
