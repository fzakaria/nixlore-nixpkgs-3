From: "neonfuz" <neonfuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gogs missing sqlite by default
Date: Thu, 28 Mar 2019 00:21:09 +0000
Message-ID: <58462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58462
X-GitHub-Login: neonfuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Ever since PAM was added to gogs, the nix file has been written in a way that disables sqlite if PAM is enabled (including by default). I fixed the issue in a PR here: https://github.com/NixOS/nixpkgs/pull/58290


### Steps to reproduce
Enable gogs as a service. It will NOT include sqlite unless you explicitly disable PAM.


## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.29, NixOS, 19.09pre173166.373488e6f4c (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(sage): `"nixpkgs-19.09pre173445.796a8764ab8"`
 - channels(root): `"nixos-19.09pre173166.373488e6f4c"`
 - nixpkgs: `/home/sage/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58462
