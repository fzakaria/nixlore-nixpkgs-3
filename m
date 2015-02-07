From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sane: Fix evaluation on ARM.
Date: Sat, 07 Feb 2015 14:40:54 +0000
Message-ID: <6216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6216
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sane package will be evaluated even if the sane service is disabled, because it is used in the default value of the configDir option.
This breaks NixOS evaluation on ARM in the default configuration, due to an assertion error in the sane package.
Fix it by setting the default configDir to an empty string and later turning an empty string to what used to be the default.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6216
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
