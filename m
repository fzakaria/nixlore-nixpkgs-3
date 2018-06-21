From: "pandaman64" <pandaman64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-env -i fails due to "unsupported builtin function 'buildenv'"
Date: Thu, 21 Jun 2018 03:18:26 +0000
Message-ID: <42319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42319
X-GitHub-Login: pandaman64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I cannot install any packages because building user environment fails each time.
The same error occurs when I try to `nix-channel --update`

### Steps to reproduce
```
$ nix-env -iA nixpkgs.hello
installing 'hello-2.10'
these paths will be fetched (0.04 MiB download, 0.19 MiB unpacked):
  /nix/store/6mab2znnw7j96k3vsdw9vyckady29r46-hello-2.10
copying path '/nix/store/6mab2znnw7j96k3vsdw9vyckady29r46-hello-2.10' from 'https://cache.nixos.org'...
building '/nix/store/7i606nrnh2hyrpri4xmqvs6jnyn67qph-user-environment.drv'...
error: unsupported builtin function 'buildenv'
builder for '/nix/store/7i606nrnh2hyrpri4xmqvs6jnyn67qph-user-environment.drv' failed with exit code 1
error: build of '/nix/store/7i606nrnh2hyrpri4xmqvs6jnyn67qph-user-environment.drv' failed
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.43, NixOS, 18.09pre140920.5b468ea6b1d (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1pre6148_a4aac7f`
 - channels(pan): `"nixpkgs-18.09pre140731.c29d2fde74d"`
 - channels(root): `"nixos"`
 - nixpkgs: `/home/pan/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42319
