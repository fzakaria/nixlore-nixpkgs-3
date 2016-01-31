From: "Adjective-Object" <Adjective-Object@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bspwm: add startThroughSession & sessionScript option
Date: Sun, 31 Jan 2016 04:30:30 +0000
Message-ID: <12711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12711
X-GitHub-Login: Adjective-Object
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First pull request to nixpkgs, I did my best to follow the [manual on submitting changes](http://hydra.nixos.org/build/31168087/download/1/nixpkgs/manual.html#chap-submitting-changes).

cc @meisternu
## Changes

Added the ability to do a more traditional bspwm startup from the login screen (using either the `bspwm-session` script provided by nixpkgs.bspwm or a custom script) as an alternative to directly runnning sxhkd & bspwm.
## Rationale

The current bspwm start process, only gives script hooks in `~/.xprofile`, `~/.xsession` and `$XDG_CONFIG_HOME/bspwm/bspwmrc`. 

If the user wants to run bswpm-specific startup logic, they have to either break separation of concerns by putting it in their bspwmrc or building a table in their xsession script to detect the sessionType, which creates a dependency on the user's environment in order to be a decently functioning desktop experience. It also eases migrating from a different distro with a bspwm setup to nixos because it means that any session startup scripts can be reused.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12711
base-commit: 183ac3f2c4daa711d7e44ca6c043dc24ab27f579
