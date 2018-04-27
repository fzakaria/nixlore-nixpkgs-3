From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixpkgs defaultLocale is not set by NixOS defaultLocale.
Date: Fri, 27 Apr 2018 16:17:59 +0000
Message-ID: <39610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39610
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forwarding issue from: https://mamot.fr/@yom/99932015049044453

## Issue description

The problem is that NixOS configuration `i18n.defaultLocale` is not being transfered to Nixpkgs config. Therefore installing `firefox-bin` package as part of the default set of packages would select `en_US` instead of the one corresponding to the default locale.

### Steps to reproduce

Add NixOS option  `i18n.defaultLocale` to `"fr_FR.UTF-8"`.
Add `pkgs.firefox-bin` as part of the `environment.systemPackages`.
$ nixos-rebuild switch
$ firefox
 --> Firefox should be in French.

## Technical details

We should probably add something like the following and ensure that the defaultLocale is processed properly as part of the minimal set of packages needed to evaluate the `pkgs` argument.

```
{config, ...}:

{ nixpkgs.config = {
    i18n.defaultLocale = config.i18n.defaultLocale;
  };
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39610
