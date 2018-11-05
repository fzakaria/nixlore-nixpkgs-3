From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: syncthing: hardcoded gui settings in unit file
Date: Mon, 05 Nov 2018 21:46:53 +0000
Message-ID: <49805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49805
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm trying to set access to syncthing wui to listen to all ips and not just localhost. So I edite the syncthing config.xml. However, no matter what I do, nothing worked. It would always use 127.0.0.1:8384.

The problem is that this seems hardcoded in the provided systemd unit file.

```
ExecStart=/nix/store/zyz36q4vv9jhdm2l3qxcg9q3c9rz4srr-syncthing-0.14.51/bin/syncthing \
  -no-browser \
  -gui-address=127.0.0.1:8384 \
  -home=/home/hyper/Syncthing/.config/syncthing
```
So this is new, because before I upgraded my system it used to work just fine.


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.78, NixOS, 19.03pre157893.1fe3328593e (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(hyper): `""`
 - channels(root): `"nixos-19.03pre157893.1fe3328593e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49805
