From: "Slabity" <Slabity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plymouth does not show password prompt with encrypted root
Date: Tue, 20 Jun 2017 05:33:26 +0000
Message-ID: <26722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26722
X-GitHub-Login: Slabity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Plymouth has the ability to ask the user for their password to decrypt their root device if necessary. Currently, Plymouth runs after the user already decrypts their device in the TTY, and as far as I can tell there is no option to override this.

### Steps to reproduce
1. Encrypt your root with LUKS.

2. Enable plymouth:

```boot.plymouth.enable = true```

3. Reboot. The init process will request your password before plymouth runs.

## Technical details

* System: NixOS 17.09pre108553.0011f9065a (HummingBird)
* Nix version: 1.11.9
* Nixpkgs version: 17.09pre108553.0011f9065a
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26722
