From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ledger udev rules outdated
Date: Tue, 15 Oct 2019 18:18:24 +0000
Message-ID: <71201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71201
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The Ledger udev rules don't work for connecting the Ledger hardware wallet to ledger-live-desktop.

### Steps to reproduce
- set `hardware.ledger.enable = true;`
- and install `ledger-live-desktop`
- try using connecting a Ledger hardware wallet to Ledger Live.

### Info
There have been some changes to Ledger's udev rules and the most recent ones can be found here:
https://github.com/LedgerHQ/udev-rules/blob/master/20-hw1.rules
More information about the change can be found via the commit history.

I've actually added those rules to `services.udev.extraRules` and it's working.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71201
