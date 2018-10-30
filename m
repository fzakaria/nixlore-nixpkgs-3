From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: service.nextcloud.config.adminpassFile doesn't accept space-separated passwords
Date: Tue, 30 Oct 2018 20:28:28 +0000
Message-ID: <49487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49487
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps to reproduce

1. Create a file `/root/db_pass.txt` with contents
```
these are several words
```
2. Enable nextcloud, add `service.nextcloud.config.adminpassFile = "/root/db_pass.txt";`
3. `nixos-rebuild switch` fails because the database creation command is ill-formed.


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.76, NixOS, 19.03pre155751.45a419ab5a2 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre155751.45a419ab5a2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49487
