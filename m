From: "deingithub" <deingithub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discord can't open links in Firefox
Date: Fri, 31 Jan 2020 15:53:17 +0000
Message-ID: <78961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78961
X-GitHub-Login: deingithub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When using current NixOS 19.09 versions for Discord and Firefox, you cannot open links by clicking on them in Discord anymore.

### Steps to reproduce

Run `nix-shell -p discord --run Discord` while having firefox open.
Log in and attempt to open any link, or perform any interaction that would open a website in firefox. It will fail silently.
For an error message, press ctrl-shift-i to bring up the inspector and type the following into the console:
```js
child_process = require("child_process")
child_process.execSync("firefox https://example.com")
```
This will fail with an error message like
```
Uncaught Error: Command failed: firefox example.com
XPCOMGlueLoad error for file /nix/store/bzr1jrf17ypd6l1rhxi4zn572sa0288b-firefox-unwrapped-72.0.2/lib/firefox/libxul.so:
/nix/store/002anz2c55ml3hwf2niz42541iwq96gh-nss-3.46.1/lib/libnss3.so: version `NSS_3.47' not found (required by /nix/store/bzr1jrf17ypd6l1rhxi4zn572sa0288b-firefox-unwrapped-72.0.2/lib/firefox/libxul.so)
Couldn't load XPCOM.
```
This error message lead me to the assumption that a libnss version mismatch between Firefox and Discord is to blame, and indeed overriding the libnss version of the discord package to a newer one fixes the problem, so that a derivation built from the expression below can normally open links.
```nix
with import <nixpkgs> {};

pkgs.discord.override {
    nss = pkgs.nss_3_49_2;
}
```
This fix doesn't seem to have had any negative impact after a few days of running with it.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.98, NixOS, 19.09.1965.274e095f761 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-19.09.1965.274e095f761"`
 - channels(cassidy): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78961
