From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: browserpass module doesn't work with firefox from nixpkgs-mozilla
Date: Sat, 03 Nov 2018 09:43:21 +0000
Message-ID: <49678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49678
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The browserpass module drops specific files for chromium, not so for Firefox. Instead it does:
```
 nixpkgs.config.firefox.enableBrowserpass = true;
```

This results in the module not being properly activated for other firefox installs, such as from nixpkgs-mozilla.

Maybe we can add extra firefox support and/or put it behind a flag.

### Steps to reproduce

Try to use `firefox-nightly` and `browserpass`.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49678
