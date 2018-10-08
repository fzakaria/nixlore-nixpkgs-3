From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.cjdns: partially broken due to nix-repl missing (18.09)
Date: Mon, 08 Oct 2018 17:08:50 +0000
Message-ID: <48064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48064
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`services.cjdns.addExtraHosts = true` causes a build failure, as it's trying to access nix-repl.

### Steps to reproduce

`services.cjdns.enable = true;
services.cjdns.addExtraHosts = true;
services.cjdns.UDPInterface.bind = "0.0.0.0:60342";
services.cjdns.UDPInterface.connectTo = {
"1.2.3.4:12345" = {
hostname = "hosta";
password = "somepassword";
publicKey = "somepubkey";
};
};`

## Technical details

Trying to update my system to 18.09:
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.74, NixOS, 18.03.133269.c4eddcf2407 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`


I assume the following line is responsible for this, but I don't see any nix-repl in there.
https://github.com/NixOS/nixpkgs/blob/4643428b6535b538a610dda08c2ff2e7694c6586/nixos/modules/services/networking/cjdns.nix#L32

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48064
