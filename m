From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: signal-desktop: ibus IME does not work
Date: Thu, 10 Jan 2019 14:10:28 +0000
Message-ID: <53757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53757
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In signal-desktop, switching to mozc with Hiragana input does not enter Hiragana; signal-desktop appears to stay with English and Latin letters.

### Steps to reproduce

With NixOS and nixpkgs master, install signal-desktop; add

```
  i18n.inputMethod.enabled = "ibus";
  i18n.inputMethod.ibus.engines = with pkgs.ibus-engines; [ mozc ];
```

to configuration; rebuild; restart Xorg, switch to Japanese in ibus; switch mozc to Hiragana input; type into Signal-Desktop and observe Latin letters instead of Hiragana.

I think entering Japanese with ibus-mozc worked fine with Signal-Desktop on Debian 9.6.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

nix-info is hanging on a download here, but some relevant versions are:

Signal-Desktop v1.19.0
ibus-mozc 2.23.2815.102

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53757
