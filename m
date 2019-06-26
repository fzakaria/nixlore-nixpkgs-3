From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update prometheus-tor-exporter to v0.4
Date: Wed, 26 Jun 2019 21:41:36 +0000
Message-ID: <63831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63831
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The prometheus-tor-exporter gives a stack trace and the following error in the journal:

> stem.OperationFailed: Not running in server mode

This seems to be a "stem 1.7+ compatibility" issue.

### Steps to reproduce

Configure tor and the prometheus tor exporter:

>  services.tor = {
>    enable = true;
>    controlPort = 9051;
>    client.enable = true;
>  };
>
>  services.prometheus.exporters.tor = {
>    enable = true;
>    listenAddress = "127.0.0.1";
>  };

Activate the config using 

`nixos-rebuild switch`

## Technical details

There's a commit on prometheus-tor_exporter master that fixes this issue. I created a private nix overlay and bumped the tor exporter to HEAD as of 1 day ago, which fixed the issue for me. Today version v0.4 was released, which includes this fix.

`nix-shell -p nix-info --run "nix-info -m"`
 - system: `"x86_64-linux"`
 - host os: `Linux 5.1.14, NixOS, 19.03.172968.3ddd23719bb (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172968.3ddd23719bb, unstable-19.09pre183693.baa75f0c25a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63831
