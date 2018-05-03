From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: TLS support is not available in Evolution's calendar view
Date: Thu, 03 May 2018 08:37:51 +0000
Message-ID: <39910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39910
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In Evolution, when adding CalDAV based calendars, remote iCals or even Google based calendars, and using TLS/SSL, Evolution refuses to sync, claiming that TLS(/SSL) support is not available, and that we should install glib-networking.

Since in the wrapper's GIO_EXTRA_MODULES definitions, glib-networking is there and pointing to an existing directory (and that mails using TLS/SSL works), my guess, is that Evolution is communicating to an external process?

### Steps to reproduce

I have `pkgs.gnome3.evolution` in my `users.extraUsers.minijackson.packages` and I have `services.gnome3.evolution-data-server` enabled.

- Launch evolution, go to the Calendar view, add either a Google account, a CalDAV based calendar or a remote iCal using a TLS/SSL connection (each of these three have different errors messages that boils down to the same)

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.38, NixOS, 18.03.132229.7cbf6ca1c84 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.1`
 - channels(root): `"nixos-18.03.132229.7cbf6ca1c84"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39910
