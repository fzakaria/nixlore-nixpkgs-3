From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fish: environment.shellAliases are not available in non-login shell
Date: Mon, 15 May 2017 13:01:40 +0000
Message-ID: <25800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25800
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Fish usually has `environment.shellAliases` available, but the aliases are now missing, when the shell is not a login shell (presumably because of https://github.com/NixOS/nixpkgs/pull/24314).

### Steps to reproduce

Have

```
  environment.shellAliases = {
      lsa = "${pkgs.coreutils}/bin/ls -lahFT0 --group-directories-first";
  };
```

Then launch `fish` as a not-login shell. Try to use `lsa`.

## Technical details

* System: 17.09pre107265.0afb6d789c (Hummingbird)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25800
