From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Add ibus-qt and ibus-anthy.
Date: Wed, 11 Mar 2015 21:10:54 +0000
Message-ID: <6765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6765
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds the anthy input method to the ibus input method framework, a programs.ibus.enable option that starts ibus with the specified plugins, and the ibus-qt plugin for ibus support in qt4.

```
programs.ibus.enable = true;
programs.ibus.plugins = [ pkgs.ibus-anthy ];
```

I'm not sure about the `programs.ibus.enable` option; I have done it in a similar way as the existing `uim.enable` option (and the plugin path handling similar to `qtPlugins`).  Maybe all ibus-related packages should be moved to the inputmethods directory as well?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6765
base-commit: afeed64bbe3861f8fc42c31b3f9e71acd83ba0ac
