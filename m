From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add `nixos-latest` channel
Date: Wed, 21 Dec 2016 17:11:56 +0000
Message-ID: <21340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21340
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking `nixos-<version>` means that, twice a year, you have to manually switch channels when a new release is cut. A `nixos-latest` channel people could opt in to, which is aliased to the latest `nixos-<version>` channel, would streamline this by automatically getting you the new release channel when it becomes available.

If the new release contains breaking changes, this would make updates stop working -- but the old channel will have stopped getting updates anyways, and unlike other package managers, this doesn't get you a busted system, it just can't build the new system until you fix the incompatbilities. The end result (you don't get updates until you fix it) is the same as if you were tracking `nixos-<version>`, but it's a noisy failure rather than a quiet one, which is, IMO, preferable.

`kmicu` on IRC points out that it could even print out the new release notes when they change.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21340
