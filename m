From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lib.updateName: use a different mechanism
Date: Tue, 11 Aug 2015 16:33:43 +0000
Message-ID: <9203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9203
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_I'm merging in a few days if there are no objections._

I found it slightly confusing that the paths of packages like `bashInteractive` didn't reflect the name seen by nix-env.  I really prefer to keep these names equal.

Now `appendToName` changes also the name-part in $out and drv paths. Name changes will cause a rebuild now, but it's a custom to use it for differently configured variants, i.e. the rebuild would happen anyway.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9203
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
