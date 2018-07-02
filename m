From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plank: Failed to get running applications
Date: Mon, 02 Jul 2018 13:48:55 +0000
Message-ID: <42873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42873
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I installed plank from unstable into a 18.03 system. It fails to get running applications.
```
[davidak@nixos:~]$ plank 

(plank:18322): Gtk-WARNING **: 15:37:12.758: Locale not supported by C library.
	Using the fallback 'C' locale.
[WARN 15:37:12.814197] [Environment:161] XDG_SESSION_CLASS not set in this environment!
[WARN 15:37:12.860595] [Preferences:192] '/run/current-system/sw/share/themes/Greybird/plank/dock.theme' is read-only!
[WARN 15:37:12.892718] Failed to get running applications: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.ayatana.bamf was not provided by any .service files
[WARN 15:37:12.898993] (Services/Matcher.c:296):plank_matcher_active_launchers: runtime check failed: (_tmp3_ != NULL)
[WARN 15:37:12.924205] Failed to register favorites: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.ayatana.bamf was not provided by any .service files
[WARN 15:37:12.994058] Creating surface took WAY TOO LONG (51ms), enabled downscaling for this cache!
```
On a different machine, also 18.03, i installed it using `nix-env -i plank -f my-fork/` where i packaged it. There i don't have this problem.

Is there anything wrong with the method described below?

https://nixos.wiki/wiki/FAQ#How_can_I_install_a_package_from_unstable_while_remaining_on_the_stable_channel.3F

### Steps to reproduce

1. add unstable channel using `nix-channel --add https://nixos.org/channels/nixos-unstable nixos-unstable`

2. include this into your `configuration.nix`
```
{ config, pkgs, ... }:

let
  unstable = import <nixos-unstable> {};
in
{
  environment.systemPackages = with pkgs; [
    unstable.plank
  ];
}
```
3. `nixos-rebuild switch --upgrade`
4. `[davidak@nixos:~]$ plank `

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.52, NixOS, 18.03.132803.2f06e04b74e (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03.132803.2f06e04b74e, nixos-hardware, nixos-unstable-18.09pre143771.a8c71037e04"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42873
