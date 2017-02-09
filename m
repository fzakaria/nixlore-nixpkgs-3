From: "SuprDewd" <SuprDewd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Implement a NixOS module for the Keybase Filesystem
Date: Thu, 09 Feb 2017 21:37:17 +0000
Message-ID: <22603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22603
X-GitHub-Login: SuprDewd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on the discussion in #22375, it would probably be a good idea to implement a module for the Keybase Filesystem (aka. KBFS). Its functionality doesn't have to be more complex than

1. making sure that /keybase exists and is writable by the correct user, and
2. doing `kbfsfuse /keybase` as the correct user.

One thing that is not clear (to me) is how this should behave in a multi-user environment, as I don't think it supports access by different keybase accounts at one mountpoint (but haven't really explored this). As a MVP it might make sense to have an option that sets which user the mount belongs to. Alternatively, it might be possible to create separate mountpoints for each user, but then one needs to make sure that the tools using KBFS (e.g. `keybase chat`) work as expected.

cc @OJFord

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22603
