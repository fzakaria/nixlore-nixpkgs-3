From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Keybinding/keyboard issues under GNOME
Date: Fri, 06 Dec 2019 18:14:26 +0000
Message-ID: <75110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75110
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm having a few issues with certain keybindings either not working or behaving strangely.

### Desktop switching

I have configured 9 virtual desktops with a corresponding `Super-N` binding to switch to the N-th workspace:
```
switch-to-workspace-1=['<Super>1']
switch-to-workspace-2=['<Super>2']
switch-to-workspace-3=['<Super>3']
switch-to-workspace-4=['<Super>4']
switch-to-workspace-5=['<Super>5']
switch-to-workspace-6=['<Super>6']
switch-to-workspace-7=['<Super>7']
switch-to-workspace-8=['<Super>8']
switch-to-workspace-9=['<Super>9']
```
This works for the most part with two issues:

- (some?) of the keybindings randomly stop working and instead of switching to the appropriate virtual desktop launch applications instead. For as much as it irritates me I haven't paid attention to which binding launches what as I immediately close those windows. So far seen a web browser, Nautilus, not sure if something else. Usually (perhaps always?) locking the screen and logging back in fixes the issue.
- the bindings only work for workspaces 1-6; I can't use `Super-7` - `Super-9` though I can switch to those with previous-next desktop bindings

### Can't input M-: in Emacs

Per the heading - I'm unable to produce `M-:` in Emacs running under GNOME. Depending on how exactly I try to input it it results in Emacs seeing different results:

- pressing keys in this order
  - Alt -> Shift -> ; results in M-;
  - Shift -> Alt -> ; results in :

with one modifier's input being lost.

I don't really know if this a GNOME issue but I'm a bit lost of how to try and troubleshoot this any further so any help would be appreciated.

### Steps to reproduce

Unknown.

## Technical details

Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
```
- system: `"x86_64-linux"`
 - host os: `Linux 5.3.13, NixOS, 19.09.1457.dae3575cee5 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1505.a7aa5dbb194"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Xorg GNOME session with GDM display manager.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75110
