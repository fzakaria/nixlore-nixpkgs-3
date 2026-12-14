From: "sochotnicky" <sochotnicky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: microsoft-identity-broker: interactive sign-in fails outside GNOME (no TLS backend for WebKit; blank page on Wayland)
Date: Mon, 14 Dec 2026 16:29:19 +0000
Message-ID: <602382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/602382
X-GitHub-Login: sochotnicky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

With `services.intune.enable = true` on a non-GNOME session (niri / sway, with XWayland through xwayland-satellite), signing in to `intune-portal` fails. There are two separate problems in the `microsoft-identity-broker` package. GNOME hides both, which is why they don't show up on a default GNOME setup.

1. No TLS backend for the broker's embedded WebKit

The user broker (`com.microsoft.identity.broker1`) is D-Bus activated, so it runs with the systemd user manager's environment. It opens its own WebKitGTK window for the interactive login. Unless something else adds glib-networking to `GIO_EXTRA_MODULES` (GNOME does this through `services.gnome.glib-networking`), WebKit has no TLS support and the login page fails right away.

The portal shows "Something went wrong. [4b25j]". Older portal versions show "No Network Connection [2604]" for the same cause when their own web view lacks glib-networking.

Setting `GIO_EXTRA_MODULES` in the shell that starts `intune-portal` does not help, because the broker doesn't inherit it.

2. Blank login page on native Wayland

With TLS fixed, the broker's "Microsoft Authentication" window opens and fetches every resource successfully (all HTTP 200 with `WEBKIT_DEBUG`), but it shows only the page footer. The login form never renders. The broker positions its window relative to the portal's window, found by its X11 window ID, and the portal runs under XWayland. The broker itself, though, opens through GTK's native Wayland backend because `WAYLAND_DISPLAY` is set.

Forcing `GDK_BACKEND=x11` for the broker makes the page render, and sign-in and device registration then complete.



### Steps to reproduce

1. Use a NixOS system without `services.desktopManager.gnome` or `services.gnome.glib-networking`, with a Wayland compositor that provides XWayland.
2. Set `services.intune.enable = true;`.
3. Run `intune-portal` and click Sign in

### Minimal reproducer

```nix

```

### Expected behaviour

The Microsoft login page appears in the broker window and sign-in completes.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.8, NixOS, 26.11 (Zokor), 26.11.20261206.55d7392`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.4
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/w0rm/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/w0rm/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/w0rm/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/w0rm/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/w0rm/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/h705jky1ajy068vnv71wp7dnc30dgkxz-lix-2.95.4/share`
 - channels(root): `""`
 - nixpkgs: `/home/w0rm/.nix-defexpr/50-home-manager/nixpkgs`

### Notify maintainers

@rhysmdnz

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/602382
