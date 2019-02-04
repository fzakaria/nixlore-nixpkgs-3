From: "p4block" <p4block@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: transmission daemon chmods download folder on start
Date: Mon, 04 Feb 2019 03:30:22 +0000
Message-ID: <55161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55161
X-GitHub-Login: p4block
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
For some reason, the package clearly chmods the download folder at service start, making me unable to manage user access to it properly. 

Furthermore it's 770 so it's completely unusable even for simple "share this folder" setups.

There are ways to work around this, but there shouldn't be a reason to. 

### Steps to reproduce
Chmod transmission's downloads folder so it's world readable, nixos rebuild, it won't be anymore.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.17, NixOS, 18.09.2096.2ff7ef373e5 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2096.2ff7ef373e5"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55161
