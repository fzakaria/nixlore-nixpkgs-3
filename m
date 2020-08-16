From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Cockpit
Date: Sun, 16 Aug 2020 14:39:27 +0000
Message-ID: <38161.c674534658@nixpkgs.nixlore.dev>
In-Reply-To: <38161@nixpkgs.nixlore.dev>
References: <38161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38161#issuecomment-674534658
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The enum thing is due to a stray enum34 dependency in python38Packages.pyscss - enum34 is a backport of the enum module, and breaks things if it's installed on Python >= 3.4. You'll need to look at why pyscss is pulling in enum34 - it's not immediately obvious to me from pyscss's default.nix, it looks correct.

A pthread link error happens if that's fixed or if Python is removed from the deps entirely. That pthread link error is, I believe, a problem with the Cockpit makefiles; I made https://github.com/cockpit-project/cockpit/pull/14480 to fix it.

With that change applied, I get
```
  WEBPACK  apps
webpack-make: Cannot find module 'stdio'
Require stack:
- /home/sbaugh/.local/src/nixpkgs/cockpitsrc/tools/webpack-make
WARNING: './tools/webpack-make' is missing on your system.
```

I don't know anything about the Javascript packaging, so no idea how to progress from here. Good luck!
