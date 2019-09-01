From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for wrapQtAppsHook
Date: Sun, 01 Sep 2019 09:13:19 +0000
Message-ID: <65399.c526901528@nixpkgs.nixlore.dev>
In-Reply-To: <65399@nixpkgs.nixlore.dev>
References: <65399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65399#issuecomment-526901528
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've a question regarding development of Qt applications on NixOS. I'll take the thing I'm attempting currently as an example.

I'd like to try out and possibly code on the current Kate master. To do so I've written a small nix expression:
```nix
{ pkgs ? import <nixpkgs> {} }:
with pkgs;
let
  kate = kdeApplications.kate.overrideAttrs (oldAttrs: rec {
    buildInputs = oldAttrs.buildInputs ++ [ ninja ripgrep vim strace ];
  });
in
  kate
```
This extends the buildInputs for Kate with some development tools. I enter the dev environment with `nix-shell --pure`. The `--pure` is there to avoid clashing with my installed version of kate.

However, the unit tests (`ctest -V`) fail with the infamous `qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""`.

In this environment, `QT_PLUGIN_PATH`, `QT_QPA_PLATFORM` and `QT_QUICK_CONTROLS_STYLE` are not set. `HOME`, `DISPLAY`, `XDG_CONFIG_DIRS` and `XDG_CONFIG_DIRS` are not set. Setting the `QT_*` variables does not solve the problem.

Is this the right way to enter a dev environment for developing Qt applications? I'm especially keen on reusing the NixPkgs definitions of the applications.

Edit: This command does work:
```bash
PATH=$PATH:/run/current-system/sw/bin ctest -V
```
Is there a way to add that to the environment in the above Nix expression?
