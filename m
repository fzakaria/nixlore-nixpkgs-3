From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: podman doesn't work well
Date: Sat, 20 Jul 2019 23:16:58 +0000
Message-ID: <65202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65202
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm trying [podman](https://github.com/NixOS/nixpkgs/blob/f5945fcf0ed8191e3a8f7e2b43a2a3997dd9f9db/pkgs/applications/virtualization/podman/default.nix), it doesn't work (or i need to configure something and i don't know what / how)

### Steps to reproduce

```bash
nix-shell --packages podman --command fish
these paths will be fetched (7.33 MiB download, 32.29 MiB unpacked):
  /nix/store/gj6bq2s52l9vgzl0wp0d37jvm2l2zcjg-podman-1.0.0-bin
  /nix/store/rgrwcdir1kbc95rk3igbj5pyk5qm56r9-podman-1.0.0
  /nix/store/zqabb6j60agkcqp5izyqm12gl5k7spcf-bash-interactive-4.4-p23-dev
copying path '/nix/store/zqabb6j60agkcqp5izyqm12gl5k7spcf-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/gj6bq2s52l9vgzl0wp0d37jvm2l2zcjg-podman-1.0.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/rgrwcdir1kbc95rk3igbj5pyk5qm56r9-podman-1.0.0' from 'https://cache.nixos.org'...

podman --version
WARN[0000] unable to find /etc/containers/registries.conf. some podman (image shortnames) commands may be limited
podman version 1.0.0

podman info
WARN[0000] unable to find /etc/containers/registries.conf. some podman (image shortnames) commands may be limited
ERRO[0000] No subuid ranges found for user "pinage404" in /etc/subuid

podman run alpine
WARN[0000] unable to find /etc/containers/registries.conf. some podman (image shortnames) commands may be limited
error creating libpod runtime: could not find a working binary (configured options: [/usr/bin/runc /usr/sbin/runc /usr/local/bin/runc /usr/local/sbin/runc /sbin/runc /bin/runc /usr/lib/cri-o-runc/sbin/runc]): invalid argument
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.58, NixOS, 19.03.173094.5f707e8e06f (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(pinage404): `"home-manager-19.03, nixos-19.03.173160.e199c174c69, nixos-unstable-19.09pre185259.362be9608c3"`
 - channels(root): `"nixos-19.03.173094.5f707e8e06f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65202
