From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] gajim: 1.0.3 -> 1.1.2
Date: Mon, 28 Jan 2019 15:25:56 +0000
Message-ID: <54817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54817
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The list of upstream changes is huge, so I'm not pasting it here in the commit message, but here is the upstream URL:

  https://dev.gajim.org/gajim/gajim/blob/gajim-1.1.2/ChangeLog

One of the most visible updates are the design changes for various dialogs and the Emoji overhauls.

On our end, we now need three more dependencies, namely `cssutils`, `precis-i18n` and `keyring`, which I added accordingly.

In addition, the test runner is now integrated into setup.py, which we now use.

I also cleaned up the package expression a bit, eg. it's no longer wrapped in a big `with lib;`, so that `nix-instantiate --parse` is able to detect attribute errors (which is very useful if you have editor integration).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/54817
base-commit: e27e11480323db005ab62ef477eb1fd28b6b62f5
