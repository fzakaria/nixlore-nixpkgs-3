From: "gomain" <gomain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installed binary with duplicating name not added to path: case of npm.
Date: Fri, 18 Oct 2019 07:51:38 +0000
Message-ID: <71315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71315
X-GitHub-Login: gomain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Having installed nodejs in my nix-profile environment, a newer version of - installed - npm is not available in path.

**To Reproduce**
Having added `https://nixos.org/channels/nixpkgs-unstable` to my channels with `nix-channel add [url]`
1. install nodejs with `nix-env -i nodejs-10.16.3` -> puts `node`, `npx`, `npm` in path.
2. Verify npm version with `npm --version` -> gets `6.9.0`
3. Install newer version of npm with `nix-env -iA nixpkgs.nodePackages.npm` -> installs version 6.11.3
4. Verify npm version with `npm --version` -> still `6.9.0`

**Expected behavior**
The newer version, i.e installed later, should be found, i.e. first.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.74, NixOS, 19.03.173522.021d733ea3f (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(joe): `"nixpkgs-20.03pre196679.65d7bf58f11"`
 - channels(root): `"nixos-19.03.173522.021d733ea3f"`
 - nixpkgs: `/home/joe/.nix-defexpr/channels/nixpkgs`
```
**workaround**
There are 3 workarounds I've been using.
1. Manually add the installed npm binary to path.
2. Not install npm in nix-profile. Start a nix shell with `nix-shell -p nodePackages.npm`
> However, `npm` now uses its own dependency `node` and not the one linked to by `~/.nix-profile/bin/node`. Which entails another workaround: setting npm config `scripts-prepend-node-path` to `true`. Nix-shells also have other adverse-effects making this an undesirable choice.
3. Not install npm in nix-profile. In each project, install npm locally with `npm install --save-dev npm`. Then run npm via `$(npm bin)/npm ...` or add it to the path manually.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71315
