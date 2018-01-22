From: "criena" <criena@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Exim fails to read certificate for outgoing SMTP connection (for incoming it works): "Permission denied"
Date: Mon, 22 Jan 2018 08:21:37 +0000
Message-ID: <34133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34133
X-GitHub-Login: criena
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

For incoming connections, exim is able to read the certificate and establish a secure TLS session. For outgoing connections on the other side, exim fails to read the same certificate, stating "Permission Denied". If I understood the exim debug messages correctly, the sending process is spawned as the "exim" user, which should have access to the certificate via a group membership.

## Technical details

> Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.77, NixOS, 17.09.2816.ae24fad5abf (Hummingbird)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.2816.ae24fad5abf"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34133
