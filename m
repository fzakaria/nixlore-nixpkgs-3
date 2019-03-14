From: "skwerlman" <skwerlman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OBS Studio not providing full source in `include`
Date: Thu, 14 Mar 2019 07:19:17 +0000
Message-ID: <57627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57627
X-GitHub-Login: skwerlman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Only the `libobs` source is included in `${obs-studio}/include`.


### Steps to reproduce
Install obs-studio


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.1, NixOS, 19.09.git.2556b7b (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.09pre172038.5d3fd3674a6"`
 - channels(skw): `"nixos-19.09pre171945.b36dc66bfea"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

I am currently trying to compile the [Advanced Scene Switcher](https://github.com/WarmUpTill/SceneSwitcher/) plugin. This plugin requires access to parts of OBS's UI source code, specifically `UI/obs-frontend-api/`. This folder is located at the root of the repo and so doesnt get copied with the rest of the sources.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57627
