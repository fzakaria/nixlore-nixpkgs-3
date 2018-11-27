From: "sgraf812" <sgraf812@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cURL 7.62 in nixpkgs 18.09 broke sssd build
Date: Tue, 27 Nov 2018 10:20:15 +0000
Message-ID: <51106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51106
X-GitHub-Login: sgraf812
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The stable branch seems to have upgraded `curl` to 7.62. This includes a [known breaking change with `sssd`](https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=913403), where [the fix](https://github.com/SSSD/sssd/commit/1ee12b05570fcfb8e4190c9ec704c5563138344d) isn't yet included in any 1.16.* release AFAICT.

### Steps to reproduce

`nix-channel --update && nix-env -i sssd`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-39-generic, Ubuntu, 18.04.1 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(sgraf): `"nixos-18.09.1420.5d4a1a3897e, nixpkgs-19.03pre160446.206a1c00bae"`
 - nixpkgs: `/afs/info.uni-karlsruhe.de/user/sgraf/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51106
