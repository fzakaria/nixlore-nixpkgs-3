From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Flatpak does not work: The name org.freedesktop.Flatpak.SystemHelper was not provided by any .service files
Date: Sat, 19 Jan 2019 12:09:09 +0000
Message-ID: <54312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54312
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Each subcommands that i run with Flatpak, i got this error

`error: The name org.freedesktop.Flatpak.SystemHelper was not provided by any .service files`


### Steps to reproduce

```sh
flatpak --version
Flatpak 1.0.5

flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
GLib-GIO-Message: 12:57:39.877: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
error: The name org.freedesktop.Flatpak.SystemHelper was not provided by any .service files

flatpak remote-add --verbose --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
F: Calling system helper: EnsureRepo
F: Opening system flatpak installation at path /var/lib/flatpak
F: Calling system helper: EnsureRepo
GLib-GIO-Message: 12:57:50.884: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
F: Calling system helper: EnsureRepo
F: Calling system helper: ConfigureRemote
error: The name org.freedesktop.Flatpak.SystemHelper was not provided by any .service files
```


## Technical details

```sh
nix-shell  -p  nix-info  --run  "nix-info -m"
- system: `"x86_64-linux"`  
- host os: `Linux 4.14.91, NixOS, 18.09.1853.c2950341d03 (Jellyfish)`  
- multi-user?: `yes`  
- sandbox: `yes`  
- version: `nix-env (Nix) 2.1.3`  
- channels(pinage404): `"nixos-18.09.1922.97e0d53d669, nixos-unstable-19.03pre166449.be445a9074f, unstable"`  
- channels(root): `"nixos-18.09.1853.c2950341d03"`  
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54312
