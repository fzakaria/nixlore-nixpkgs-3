From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rxvt_unicode: Add terminfo output to propagated-user-env-packages
Date: Tue, 26 May 2015 04:58:12 +0000
Message-ID: <7999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7999
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #7787. I'm not completely sure why the problem in that issue happens (I can't replicate it) as urxvt explicitly sets the `TERMINFO` environment variable like this: https://github.com/exg/rxvt-unicode/blob/8cfa002d973c2e6397085f42c3d274dccb7dd77d/src/init.C#L932. But regardless, doing this helps with commands like `sudo -E` and should be the right thing to do.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7999
base-commit: 4128b474f4fabca1f389971cf321e07f466f10c6
