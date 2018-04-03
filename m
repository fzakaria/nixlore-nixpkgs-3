From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: keepalived NixOS module bug
Date: Tue, 03 Apr 2018 13:21:48 +0000
Message-ID: <38391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38391
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
With `useVmac = true;` from  `./nixos/modules/services/networking/keepalived`.

`curl http://169.254.169.254/latest/meta-data/` does not work anymore on AWS.

returns a curl error 7. It is supposed to return meta-data.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.7, NixOS, 17.09.git.12512f2 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.2182.7f6f0c49f0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38391
