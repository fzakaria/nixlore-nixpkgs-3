From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add expression for Brother DS Series scanner driver
Date: Wed, 11 Mar 2015 21:57:05 +0000
Message-ID: <6766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6766
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package installs a closed-source scanner driver for the DS series scanners from Brother.  There are a few odd things about it:
1. A .deb file must be manually downloaded and placed in `/tmp`
2. In order for SANE front-ends (e.g. scanimage) to see the proprietary back-end, users must manually set two environment variables before using a front-end:
   
   ```
   export LD_LIBRARY_PATH=~/.nix-profile/lib/sane
   export SANE_CONFIG_DIR=~/.nix-profile/etc/sane.d
   ```

Item (1) from above is due to the fact that you must accept the EULA before downloading a file.  And (2) is because SANE front-ends won't know where to look to find back-ends installed by the user.  Any suggestions for either of this issues is welcome.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6766
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
