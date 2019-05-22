From: "sixears" <sixears@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unison fails t build, citing 'Unbound value Gpointer.region_of_string' (nixOs 19.03)
Date: Wed, 22 May 2019 08:25:26 +0000
Message-ID: <61867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61867
X-GitHub-Login: sixears
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to install unison (2.51.2) on nixos 19.03 fails thusly:

```
ocamlopt -I /nix/store/mk7a5hkrhi24yhzi903cd88m9jjcjzmc-lablgtk-2.18.6/lib/ocaml/4.06.1/site-lib/lablgtk2 -g -unsafe-string -I lwt -I ubase -I system -I fsmonitor -I fsmonitor/linux -I fsmonitor/windows -I system/generic -I lwt/generic -I +lablgtk2 -c /build/source/src/uigtk2.ml
File "/build/source/src/uigtk2.ml", line 26, characters 24-41:
Warning 3: deprecated: String.capitalize
Use String.capitalize_ascii instead.
File "/build/source/src/uigtk2.ml", line 97, characters 5-30:
Error: Unbound value Gpointer.region_of_string

```

### Steps to reproduce

```
nix-env -i unison
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.41, NixOS, 19.09.git.f29d398 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - nixpkgs: `/nix/var/nixpkgs/release-19.03.f29d398/default.nix`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61867
