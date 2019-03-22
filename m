From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox-bin does not detect language
Date: Fri, 22 Mar 2019 23:27:16 +0000
Message-ID: <58153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58153
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The package `firefox-bin` does not detect the locale for the package to download.
The source code attempts to use `config.i18n.defaultLocale`, but does not detect it, and
automatically falls back to `en-US`. There is also no package option to override the locale. 

### Steps to reproduce
Install `firefox-bin`, either with nix-env as a normal user, or with `environment.systemPackages`, while the locale is set to something other than `en-US`


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.3, NixOS, 19.09.git.6e982c4 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.09pre173166.373488e6f4c"`
 - channels(artemis): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

I made a rather hacky patch to add a locale option to the firefox-bin package (replacing the literal string "en-US", but I would not consider it mergable.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58153
