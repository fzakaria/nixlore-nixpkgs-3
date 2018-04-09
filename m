From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Guake: glib.GError: Failed to contact configuration server
Date: Mon, 09 Apr 2018 07:15:46 +0000
Message-ID: <38634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38634
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Guake 0.8.3 fails to launch on 18.03, while running GNOME. Here's the error: https://paste.pound-python.org/show/LlJk7Y2YixSyGB7ienL9/.

### Steps to reproduce
On NixOS 18.03 with GNOME installed, install Guake with:

```bash
nix-env -i guake
```

and launch it by running `guake` in GNOME Terminal. If you want the configuration files I used, [here](https://github.com/fusion809/NixOS-configs) they are. 

## Technical details
`nix-shell -p nix-info --run "nix-info -m"` returns:


```bash
  - system: `"x86_64-linux"`
 - host os: `Linux 4.14.32, NixOS, 18.03.131802.4b4bbce199d (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.03"`
 - channels(fusion809): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38634
