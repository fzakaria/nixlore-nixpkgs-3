From: "amz-x" <amz-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: Pantheon 9 packaging
Date: Wed, 19 Aug 2026 17:18:17 +0000
Message-ID: <554381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554381
X-GitHub-Login: amz-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260819171817.6HuJHm7vmDlIrUHyW3DyxetbKHgATAQYDF5xoCxBiTI@z>

# Summary

This is a tracking issue for packaging **Pantheon 9** (elementary OS's desktop shell) in nixpkgs. Pantheon 9 brings a significant set of updates across the shell, core apps, and supporting libraries compared to what's currently packaged.

WIP work is happening on a fork here:
👉 https://github.com/amz-x/nixpkgs/tree/nixos-unstable-pantheon

This issue is meant to coordinate review, track outstanding package updates, and surface blockers before opening PRs against master.

# Pantheon 9: Packaging Status

> **Last updated:** Wednesday, 30 December 2026
> **Repository:** [`amz-x/nixpkgs`](https://github.com/amz-x/nixpkgs)
> **Tracking branch:** [`nixos-unstable-pantheon`](https://github.com/amz-x/nixpkgs/tree/nixos-unstable-pantheon)
> **Commit:** [`d549bd2` — unstable/pantheon: 2026-12-30](https://github.com/amz-x/nixpkgs/commit/d549bd29bb7f753b1642e2a3cc2a952095769741)
> **Base:** nixpkgs `c4761e9` (2026-12-28)
> **Previous status:** [`3dd4b1d` — unstable/pantheon: 2026-10-30](https://github.com/amz-x/nixpkgs/commit/3dd4b1dd134c3a422dcb45e8e297ab5d706f25b4)
> **Overall status:** ✅ Pantheon 9 core on tagged releases · GNOME 51 platform · stable in daily use

---

## Table of Contents

- [Overview](#overview)
- [What Changed Since 2026-10-30](#what-changed-since-2026-10-30)
- [Status Legend](#status-legend)
- [Summary](#summary)
- [Core Components](#core-components)
  - [Mutter 51.2 and GNOME Settings Daemon 51.1](#mutter-512-and-gnome-settings-daemon-511)
  - [Gala 9.0.0](#gala-900)
  - [Greeter](#greeter)
  - [Wingpanel 9.0.0](#wingpanel-900)
  - [Wingpanel Indicators](#wingpanel-indicators)
  - [System Settings 9.0.0](#system-settings-900)
  - [Session, Onboarding and Shortcut Overlay](#session-onboarding-and-shortcut-overlay)
- [Applications](#applications)
- [Services](#services)
- [Theming and Artwork](#theming-and-artwork)
- [Libraries](#libraries)
- [Shared and Third-Party Packages](#shared-and-third-party-packages)
- [Removed Packages](#removed-packages)
- [NixOS Module Changes](#nixos-module-changes)
- [Lock Screen, Suspend and Resume](#lock-screen-suspend-and-resume)
- [Screen Brightness](#screen-brightness)
- [Variable Refresh Rate (VRR)](#variable-refresh-rate-vrr)
- [NixOS VM Test](#nixos-vm-test)
- [Known Limitations](#known-limitations)
- [Testing and Feedback](#testing-and-feedback)

---

## Overview

This document tracks the packaging state of the Pantheon 9 desktop environment in nixpkgs.

> [!NOTE]
> **Pantheon 9 is released upstream, and the core desktop now builds from tagged releases.** Gala, Wingpanel, System Settings, Quick Settings, the Applications menu, the Dock, the session, the portal and most settings plugs use their **9.x tags**. **37 of 77** Pantheon packages build from a tagged release. The rest are still on **unstable git references** (`X.Y.Z-unstable-YYYY-MM-DD`), mostly because upstream has not tagged them since the fixes they need.
>
> The desktop as a whole is **quite stable** in daily use: login, lock, suspend and resume, the panel and indicators, System Settings and the core apps all work reliably, and the VM test covers these paths. A future rebase onto newer upstream code can still break something. Packages on git references are marked `# nixpkgs-update: no auto update` so the update bot does not revert them to an older tag.

The branch is kept as a single commit on top of `nixos-unstable` and rebased for each status update. The work covers five areas:

1. **Platform:** Pantheon on **Mutter 51.2** and **GNOME Settings Daemon 51.1** (GNOME 51), with a pure Wayland session started by LightDM.
2. **Releases:** moving each component to its Pantheon 9 release as upstream tags it.
3. **Stability:** crash, memory-leak, focus and suspend fixes across the shell and apps.
4. **Features:** Remote Desktop in Sharing settings, a GTK4 Privacy indicator, per-display VRR switching, and certificate trust prompts for Mail and Online Accounts.
5. **Testing:** a broad NixOS VM test.

---

## What Changed Since 2026-10-30

**Highlights**
- **Pantheon 9 releases:** Gala **9.0.0**, Wingpanel **9.0.0**, System Settings **9.0.0**, Quick Settings **9.0.0**, Applications menu **9.0.0**, Dock **9.1.0**, Session settings **9.1.0**, Settings daemon **9.1.0**, Notifications **9.0.0**, XDG portal **9.0.0**, Contractor **9.0.0**, pantheon-wayland **9.0.0**, and the Date & Time, Desktop, Display, Keyboard, Mouse & Touchpad, Power, User Accounts and Wacom plugs at **9.x**.
- **GNOME 51:** Pantheon now uses the default `mutter` (**51.2**) and `gnome-settings-daemon` (**51.1**, built with systemd support) instead of the pinned 50 versions.
- **Calendar 9.0.0 is GTK4**, with six upstream fixes for recurring events, duplicate events and reminders. **Tasks 8.0.0** is GTK4 too.
- **Suspend:** Gala no longer crashes the unlock greeter when input arrives while the system is suspending.
- **Gaming:** Gala no longer leaves fullscreen games (often Wine games) without keyboard focus after a workspace switch.
- **Login:** no text console flashes between the greeter and the session any more; the greeter's *Manual Login* button is no longer pushed off screen.
- **Mail 8.0.2:** asks whether to trust self-signed certificates (for example a local mail bridge) instead of failing, and two crashes are fixed. Online Accounts asks the same way.
- **Applications menu:** launches apps in their own systemd scopes, and its calculator and unit converter work.
- **Power indicator:** no more duplicate rows for Bluetooth devices, and headsets and mice show up at login.

**Now upstream** (patches dropped because the new releases include the change)
- **Brightness:** Gala 9.0.0 ships the `io.elementary.gala.BrightnessManager` interface, and the Power plug 9.0.0 uses it. The three brightness patches (Gala, Power indicator, Power plug) are gone.
- **Caps Lock / Num Lock:** the Keyboard indicator now gets the lock state from Gala upstream. The Wingpanel and Keyboard indicator patches are gone.
- **Dock:** Dock 9.1.0 launches apps in systemd scopes itself.
- **Granite 7.9.0:** includes the Contractor D-Bus name fix.

**Also dropped:** Gala's background manager guard patch, Files' activation token patch, Terminal's new tab patch, and the Mouse & Touchpad plug's `touchegg` path patch.

**Patches added:** Gala: 4 · Applications menu: 3 · Power indicator: 2 · Privacy indicator: 1 · Calendar: 6 · Mail: 3 · Music: 2 · Monitor: 1 · Calculator, Maps, Videos: 1 upstream backport each · Online Accounts: 1 · Date & Time and Network plugs: 1 path fix each · Icons: 1 · LightDM: 1 · NetworkManager applet: 1

---

## Status Legend

| Symbol | Meaning |
|:---:|---|
| ✅ | Tagged upstream release, no downstream patches |
| 🩹 | Downstream patches applied |
| 🧪 | Built from an unstable git reference |
| 🆕 | New package on this branch |
| ⚠️ | Known issues remain |

---

## Summary

| Component | Version on branch | Source | Patches | Status |
|---|---|---|:---:|:---:|
| Mutter | 51.2 | Tag | nixpkgs only | ✅ |
| GNOME Settings Daemon | 51.1 | Tag | nixpkgs only | ✅ |
| Gala | 9.0.0 | Tag | 9 | 🩹 |
| Greeter | 8.1.2-unstable-2026-12-29 | git | 4 | 🧪 🩹 |
| Wingpanel | 9.0.0 | Tag | 2 | 🩹 |
| Quick Settings | 9.0.0 | Tag | — | ✅ |
| Applications menu | 9.0.0 | Tag | 3 | 🩹 |
| Other indicators | 2026-09-22 to 2026-12-27 | git | Some | 🧪 🩹 |
| System Settings | 9.0.0 | Tag | 1 | 🩹 |
| Dock | 9.1.0 | Tag | 2 | 🩹 |
| AppCenter | 8.5.0 | Tag | 10 | 🩹 |
| Calendar | 9.0.0 | Tag | 6 | 🩹 |
| Mail | 8.0.2 | Tag | 3 | 🩹 |
| Files | 7.3.3-unstable-2026-12-08 | git | 1 fix | 🧪 🩹 |
| Icons | 9.0.0-unstable-2026-12-11 | git | 1 | 🧪 🩹 |
| Granite 9 | 7.9.0-unstable-2026-12-29 | git | — | 🧪 🆕 |
| Granite 7 | 7.9.0 | Tag | — | ✅ |
| Granite 6 | 6.2.0 | Tag | 1 | 🩹 |

---

## Core Components

### Mutter 51.2 and GNOME Settings Daemon 51.1

Pantheon now uses the default GNOME 51 packages:

- **Mutter:** `pantheon.mutter = pkgs.mutter`, which this commit bumps from 51.1 to **51.2**. It carries nixpkgs' own fix for a segfault in `meta_wayland_init_egl` ([GNOME/mutter!5470](https://gitlab.gnome.org/GNOME/mutter/-/merge_requests/5470)); the branch adds no Mutter patches.
- **GNOME Settings Daemon:** `pkgs.gnome-settings-daemon.override { withSystemd = true; }`, version **51.1**.

**Status:** ✅ No branch-specific patches

The branch still renames `mutter48` → `mutter50` (now **50.7**) and `gnome-settings-daemon48` → `gnome-settings-daemon50` (**50.1**), but Pantheon no longer uses them.

### Gala 9.0.0

Pantheon's window manager and compositor. It also runs the login screen (see [Greeter](#greeter)).

**Status:** 🩹 Tagged release, 9 patches

**Patches:**
- **`feature-desktop-integration-close-window.patch`:** adds a D-Bus method to close a window, used by the Dock's *Close All Windows* action ([elementary/gala#2202](https://github.com/elementary/gala/pull/2202), rebased).
- **`fix-close-panel-popovers-on-background-click.patch`:** clicking the wallpaper closes open panel popovers.
- **`fix-osk-input-purpose-while-disabled.patch`:** Gala still sent the input purpose to the on-screen keyboard daemon when the daemon appeared, even with the OSK disabled, which hit an assertion. Since upstream #2964 skips it while disabled, the patch also resends it once the OSK is enabled.
- **`fix-background-blur-redraw-loop.patch`:** stops the dock from being re-blurred on every unrelated frame.
- **`fix-lock-screen-pointer-activity.patch`:** moving the mouse wakes the lock screen, not just a key press.
- 🆕 **`fix-greeter-start-during-suspend.patch`:** input just before suspend made Gala ask for a greeter, which LightDM then started while systemd had `user.slice` frozen. The greeter got no session and its Gala aborted. Gala now waits until logind has finished resuming.
- 🆕 **`fix-input-context-double-unref.patch`:** IBus can connect twice at login. Replacing the first input context unreferenced it twice, which **hung Gala with only the wallpaper on screen**.
- 🆕 **`fix-greeter-work-area.patch`:** the greeter maximized before Wingpanel reserved its space, so Mutter moved it below the panel at full monitor height and the **Manual Login** button ended up off screen. The greeter window now fits the work area.
- 🆕 **`fix-workspace-switch-focus.patch`:** switching workspaces removed the focus Mutter gave the window on the new workspace and restored it only after the animation. Wine games often never got it back, leaving a **fullscreen game with the mouse but no keyboard**.

**Dropped since 2026-10-30:** `feature-brightness-manager.patch` (upstream in 9.0.0) and `fix-background-manager-guard-missing-actors.patch`.

**Packaging changes:** adds `libglycin`.

### Greeter

The LightDM login screen for Pantheon. LightDM starts Gala with `GALA_SESSION_TYPE=greeter`, and Gala launches Wingpanel, the greeter session manager, the login UI and the settings daemon.

**Status:** 🧪 🩹 Unstable git reference (`f67c222`, 2026-12-29), 4 patches

**Patches:**
- **`fix-hardcode-fallback-background.patch`:** points the fallback wallpaper at the Nix store ([elementary/greeter#360](https://github.com/elementary/greeter/issues/360)).
- **`fix-sysconfdir-install.patch`:** fixes the install path of LightDM's configuration file.
- **`fix-duplicate-user-cards-leak.patch`:** stops user cards being added again every time AccountsService reports a user.
- **`fix-password-before-prompt.patch`:** keeps a password typed before LightDM asks for it (for example while the fingerprint reader is still waiting after resume) ([elementary/greeter#849](https://github.com/elementary/greeter/issues/849)).

**Packaging changes:** drops the leftover `gtk3`, `libhandy`, `gdk-pixbuf`, `gnome-desktop`, `lcms2`, `libxkbcommon` and `mutter` dependencies.

### Wingpanel 9.0.0

The top panel.

**Status:** 🩹 Tagged release, 2 patches

**Patches:**
- **`fix-close-indicator-on-escape.patch`:** indicator popovers close on Escape again.
- **`fix-indicators.patch`:** NixOS indicator path.

**Dropped since 2026-10-30:** `feature-lock-state-interface.patch`. The Keyboard indicator now gets Caps Lock and Num Lock state from Gala upstream.

**Packaging changes:** adds `hicolor-icon-theme`; enables `strictDeps` and `__structuredAttrs`.

### Wingpanel Indicators

| Indicator | Version on branch | Status | Changes |
|---|---|:---:|---|
| Applications menu | 9.0.0 | 🩹 | 3 patches (below) |
| Bluetooth | 8.0.0-unstable-2026-12-10 | 🧪 | Bumped |
| Date & Time | 2.4.2-unstable-2026-12-11 | 🧪 | Bumped |
| Keyboard | 2.4.2-unstable-2026-12-15 | 🧪 🩹 | Lock state patch dropped (upstream); keeps `fix-paths.patch` for *Show Keyboard Layout* |
| Network | 8.0.1-unstable-2026-12-11 | 🧪 | Bumped |
| Night Light | 2.1.3-unstable-2026-12-11 | 🧪 | Bumped |
| Notifications | 7.1.1-unstable-2026-12-27 | 🧪 🩹 | `fix-initial-dnd-icon.patch` |
| Power | 8.0.2-unstable-2026-12-13 | 🧪 🩹 | Brightness patch dropped; 2 new patches (below) |
| Privacy | 0-unstable-2026-09-22 | 🧪 🩹 🆕 | GTK4 port; new location patch (below) |
| Quick Settings | 9.0.0 | ✅ | Tagged release |
| Sound | 8.0.3-unstable-2026-12-18 | 🧪 | Bumped |

**Applications menu patches:**
- 🆕 **`feature-launch-apps-in-systemd-scopes.patch`:** launches each app in its own systemd scope ([elementary/applications-menu#726](https://github.com/elementary/applications-menu/pull/726)).
- 🆕 **`fix-high-depth-icons.patch`:** one 16-bit PNG icon in the grid made GTK's GPU renderer switch to high-depth buffers, where some SVG icons (for example Proton Mail Bridge's) turned into **black squares**. Such icons are converted to 8-bit.
- 🆕 **`fix-paths.patch`:** runs `bc` from the store for the search's calculator and unit converter, and always enables them, since `bc` isn't on the session's `PATH`.

**Power indicator patches:**
- **`feature-always-show-indicator.patch`:** shows the indicator on desktops without a battery or backlight, so power profiles can be switched.
- 🆕 **`fix-duplicate-device-rows.patch`:** every Bluetooth reconnect of a device that reports its battery (headset, mouse) added another row, because GTK4's `destroy ()` no longer removes the widget.
- 🆕 **`fix-bluetooth-devices-at-startup.patch`:** headsets and mice only appeared after a reconnect, because startup skipped devices BlueZ reports with unknown technology and state.
- **`fix-paths.patch`:** launches `gnome-power-statistics` from the store.

**Privacy indicator patches:**
- **`feature-port-to-gtk4.patch`:** ports the GTK3 indicator to GTK4, replacing `bamf` and `lsof` with reading `/proc` and mapping camera users to apps through their systemd scope.
- 🆕 **`feature-animate-location-in-use.patch`:** pulses the location icon only while an app is actually requesting a location, not while a long-running GeoClue client just keeps the connection open.

### System Settings 9.0.0

**Status:** 🩹 Tagged release, 1 patch

- **`fix-plugs-path-env.patch`:** finds plugs through `SWITCHBOARD_PLUGS_PATH` (set by the wrapper) instead of `/usr` and `/usr/local`.
- The wrapper sets `dontMoveSystemdUserUnits`, since its `lib/systemd/user` is already a symlink.

**Plugs:**

| Plug | Version on branch | Status | Changes |
|---|---|:---:|---|
| About | 8.2.3-unstable-2026-12-17 | 🧪 | Bumped |
| Applications | 8.3.1 | ✅ | Tagged release |
| Bluetooth | 8.0.2-unstable-2026-12-01 | 🧪 | Bumped |
| Date & Time | 9.0.0 | 🩹 | 🆕 `fix-paths.patch`: reads the time zone list from `tzdata` in the store, since NixOS has no `/usr/share/zoneinfo` |
| Desktop | 9.0.0 | ✅ | Tagged release |
| Display | 9.0.0 | 🩹 | VRR switch (see [VRR](#variable-refresh-rate-vrr)); adds `pantheon-wayland` |
| Keyboard | 9.1.0 | 🩹 | Keeps the *Install Unlisted Engines* hiding patch (it uses apt) and `fix-paths.patch`; now finds keyboard shortcut schemas from the Dock, Gala, Mutter and the Sound indicator; `xkeyboard-config` replaces `libxklavier` |
| Mouse & Touchpad | 9.0.0 | ✅ | Tagged release; `touchegg` path patch dropped |
| Network | 8.2.0-unstable-2026-12-03 | 🧪 🩹 | 🆕 `fix-paths.patch`: launches `nm-connection-editor` from the store for the connection, advanced and VPN pages |
| Notifications | 8.0.1-unstable-2026-12-13 | 🧪 | Bumped |
| Online Accounts | 8.0.2-unstable-2026-12-01 | 🧪 🩹 | 🆕 Certificate trust prompt (below) |
| Power | 9.0.0 | ✅ | Tagged release; brightness patch dropped (upstream) |
| Printers | 8.0.2-unstable-2026-12-03 | 🧪 | Bumped |
| Screen Time & Limits | 8.0.2 | 🩹 | Upstream renamed `switchboard-plug-parental-controls` to `settings-screentime-limits`; NixOS config patches renamed `fix-create-pam-time-conf.patch` and `fix-disable-applications-tab.patch`; systemd units now installed under `lib/systemd` |
| Security & Privacy | 8.0.3 | ✅ | Tagged release |
| Sharing | 8.0.3-unstable-2026-12-17 | 🧪 🩹 | `feature-remote-desktop.patch` (RDP via `gnome-remote-desktop`, port of [elementary/settings-sharing#60](https://github.com/elementary/settings-sharing/pull/60)) |
| Sound | 8.0.3-unstable-2026-12-03 | 🧪 | Bumped |
| User Accounts | 9.0.0 | ✅ | Tagged release |
| Wacom | 9.0.0 | ✅ | Tagged release; no longer needs `libx11` / `libxi` |

**Online Accounts: `feature-trust-prompt-for-mail-certificates.patch`:** mail servers with self-signed or unknown-CA certificates were rejected with "Unacceptable TLS certificate", because nothing in the session asked the user. The plug now shows Evolution Data Server's trust prompt, as Evolution does.

### Session, Onboarding and Shortcut Overlay

- **Session settings 9.1.0** (tag): keeps `fix-no-autostart.patch`; the `-Dx11=false` build flag is gone.
- **Default settings** (8.1.1-unstable-2026-10-13): unchanged.
- **Onboarding** (8.1.0-unstable-2026-12-18): bumped; Granite 9.
- **Shortcut overlay** (8.1.0-unstable-2026-12-11): bumped; Granite 9.

---

## Applications

| Application | Version on branch | Status | Notes |
|---|---|:---:|---|
| AppCenter | 8.5.0 | 🩹 | 10 memory and crash patches plus glibc allocator tuning (unchanged) |
| Calculator | 9.0.0 | 🩹 | Upstream backport: remove the `image-button` class so buttons look better ([elementary/calculator#313](https://github.com/elementary/calculator/pull/313)) |
| Calendar | 9.0.0 | 🩹 | **Ported to GTK4** upstream (`gtk4`, `libadwaita`, `libshumate`, `evolution-data-server-gtk4`); 6 patches (below) |
| Camera | 9.0.0 | ✅ | |
| Code | 8.4.0-unstable-2026-12-19 | 🧪 | |
| Contacts | 0-unstable-2026-12-14 | 🧪 🆕 | |
| Dock | 9.1.0 | 🩹 | *Close All Windows* and allocation fix; systemd scope patch dropped (upstream) |
| Feedback | 8.1.1-unstable-2026-12-17 | 🧪 🩹 | nixpkgs AppStream metadata path patch |
| Files | 7.3.3-unstable-2026-12-08 | 🧪 🩹 | Forces `SHELL=/bin/sh` for its pkexec helper; activation token patch dropped |
| Icon Browser | 8.1.0-unstable-2026-10-12 | 🧪 | |
| Mail | 8.0.2 | 🩹 | 3 new patches (below) |
| Maps | 9.0.0 | 🩹 | Upstream backport: Backspace and Delete in the search popover ([elementary/maps#196](https://github.com/elementary/maps/pull/196)) |
| Monitor | 8.0.1-unstable-2026-12-26 | 🧪 🩹 | 4 patches; NVIDIA support disabled (below) |
| Music | 9.0.0 | 🩹 | Cover image size ([#856](https://github.com/elementary/music/pull/856)); no longer claims `audio/3gpp` ([#859](https://github.com/elementary/music/pull/859)) |
| Photos | 8.0.2-unstable-2026-12-26 | 🧪 | |
| Screenshot | 9.0.0 | ✅ | |
| Sideload | 6.3.1-unstable-2026-12-11 | 🧪 | |
| Tasks | 8.0.0 | ✅ | **GTK4** release; drops `clutter-gtk`, `libchamplain`, `libgee` and `libhandy` |
| Terminal | 8.1.0-unstable-2026-12-08 | 🧪 | New tab patch dropped |
| Videos | 9.0.0 | 🩹 | Upstream backport: bring the existing window to the front ([elementary/videos#424](https://github.com/elementary/videos/pull/424)); settings popover and Escape fixes |

**Calendar patches** (each from an upstream pull request):
- Reminder duration parsing ([#974](https://github.com/elementary/calendar/pull/974))
- Saving recurring events ([#976](https://github.com/elementary/calendar/pull/976))
- Duplicate events in the agenda view ([#979](https://github.com/elementary/calendar/pull/979))
- Duplicate events in the month view ([#980](https://github.com/elementary/calendar/pull/980))
- Wrong start date when editing a recurring event ([#981](https://github.com/elementary/calendar/pull/981))
- Handling all popover actions in the calendar view ([#990](https://github.com/elementary/calendar/pull/990))

**Mail patches:**
- 🆕 **`feature-trust-prompt-for-mail-certificates.patch`:** self-signed certificates (for example a local mail bridge's) failed with "Unacceptable TLS certificate". Mail now shows Evolution Data Server's trust prompt.
- 🆕 **`fix-wayland-tooltip-crash-on-closed-window.patch`:** on Wayland, GTK3 tooltips kept a pointer to a closed window (such as a context menu) and crashed Mail. To be dropped with the GTK4 port.
- 🆕 **`fix-crash-on-very-long-messages.patch`:** messages taller than 32,767 pixels crashed Mail; the message view's height is capped and the rest scrolls inside it.

**Monitor patches:**
- **`feature-increase-log-chunk-size.patch`:** loads 2,000 log entries at a time.
- **`fix-log-missing-priority-crash.patch`:** journal entries without a priority no longer crash the log view.
- **`fix-storage-usage.patch`:** counts used space on LUKS and LVM volumes on NVMe drives (rebased).
- 🆕 **`fix-build-without-nvidia.patch`:** upstream's new NVIDIA (NVML) code was built even with `-Dnvidia=disabled`. NVIDIA support is disabled because it links `libnvidia-ml`, which only the NVIDIA driver provides, and the app would not start without it.

---

## Services

| Service | Version on branch | Status | Notes |
|---|---|:---:|---|
| Bluetooth daemon | 8.0.0 | ✅ | Tagged release |
| Captive network assistant | 9.0.0 | ✅ | |
| Contractor | 9.0.0 | ✅ | Tagged release; `io.elementary.Contractor` D-Bus name |
| GeoClue agent | 1.0.6-unstable-2023-04-11 | 🧪 | Latest upstream commit |
| Notifications | 9.0.0 | 🩹 | Tagged release; close button icon fix for dark mode |
| Polkit agent | 8.1.0-unstable-2026-12-19 | 🧪 | |
| Settings daemon | 9.1.0 | ✅ | Tagged release |
| XDG desktop portal | 9.0.0 | ✅ | Tagged release |

---

## Theming and Artwork

| Package | Version on branch | Status | Notes |
|---|---|:---:|---|
| Icons | 9.0.0-unstable-2026-12-11 | 🧪 🩹 | 🆕 `fix-composite-svg-xlink-prefix.patch`: composited MIME type icons rendered **blank** in GTK 4.22, whose SVG parser only understands the literal `xlink:href` prefix |
| GTK stylesheet | 8.2.2-unstable-2026-12-11 | 🧪 | |
| Redacted script font | 5.1.0-unstable-2026-05-06 | 🧪 | Meson build; fontconfig symlink fix |
| Sound theme | 1.1.0-unstable-2026-10-03 | 🧪 | |
| Wallpapers | 8.0.0-unstable-2026-11-17 | 🧪 | |

---

## Libraries

| Library | Attribute | Version on branch | Status | Notes |
|---|---|---|:---:|---|
| Granite 9 | `pantheon.granite9` | 7.9.0-unstable-2026-12-29 | 🧪 🆕 | GTK4, git `f45daff`. Used by Feedback, Onboarding, the Shortcut overlay and Icons |
| Granite 7 | `pantheon.granite7` | 7.9.0 | ✅ | The Contractor rename is now upstream, so the patch is gone |
| Granite 6 | `pantheon.granite` | 6.2.0 | 🩹 | GTK3. Still patched for Contractor's D-Bus rename ([elementary/granite#1051](https://github.com/elementary/granite/pull/1051)) |
| live-chart | `pantheon.live-chart` | 2.0.0-unstable-2026-09-23 | 🧪 | |
| pantheon-wayland | `pantheon.pantheon-wayland` | 9.0.0 | ✅ | Tagged release |

Granite 6, Granite 7, Granite 9 and Wingpanel now build with `strictDeps` and `__structuredAttrs`.

---

## Shared and Third-Party Packages

| Package | Version on branch | Notes |
|---|---|---|
| LightDM | nixpkgs version | 🩹 Upstream fix for Wayland session TTYs ([ubuntu/lightdm#483](https://github.com/ubuntu/lightdm/pull/483)); 🆕 `fix-wayland-session-vt-flash.patch` keeps the session's VT in graphics mode and the DRM devices open, so **no text console flashes** between the greeter and the session |
| Zeitgeist | nixpkgs version | 🩹 `fix-thread-safety.patch` (heap corruption in in-process clients such as the Applications menu) |
| NetworkManager applet | nixpkgs version | 🩹 🆕 Adds **WireGuard** to the VPN type list in `nm-connection-editor`, used by the Network plug's VPN page |
| Pantheon Tweaks | 2.6.0 | Adds `appstream` |
| Namarupa indicator | 0-unstable-2026-10-28 | [`amz-x`](https://github.com/amz-x/wingpanel-indicator-namarupa) fork; StatusNotifierItem (AppIndicator) tray icons; adds an update script and `amz-x` as maintainer |

**GNOME 51 point releases in this commit:** Mutter 51.2, GNOME Shell 51.2, Nautilus 51.2, GNOME Control Center 51.2.1, GNOME Remote Desktop 51.1 (used by the Sharing plug), Evolution Data Server 3.62.2 and Evolution 3.62.2 (used by Mail, Calendar, Tasks and Online Accounts), File Roller 44.8 (used by Contractor's archive actions), VTE 0.84.3 (used by Terminal), libglycin 2.2.6, libshumate 1.7.1 and others.

---

## Removed Packages

| Package | Reason | Since |
|---|---|---|
| `pantheon.wingpanel-indicator-a11y` | Abandoned upstream | 2026-09-13 |
| `pantheon.elementary-print-shim` | Abandoned upstream | 2026-10-28 |

Both throw an error with a removal notice.

---

## NixOS Module Changes

**`services.desktopManager.pantheon`:**
- Enables `ibus` as the default input method.
- Starts the `io.elementary.settings-daemon`, `io.elementary.desktop.agent-polkit` and `io.elementary.bluetooth` user services from one shared definition, all with `PATH` unset so apps they launch get the session's `PATH`.
- Starts `pantheon-parental-controls-client` as a user service, now also with `PATH` unset.
- Adds `gnome-remote-desktop` to the session when `services.gnome.gnome-remote-desktop.enable` is set.

**`services.xserver.displayManager.lightdm`:**
- 🆕 New **`debug`** option: runs LightDM with `--debug` and sends LightDM and X server output to the journal. The NixOS test helpers turn it on by default, and the LightDM test checks both logs.

**`services.xserver.displayManager.lightdm.greeters.pantheon`:**
- Adds `pantheon.elementary-greeter` to `environment.systemPackages`, since Gala launches the greeter by name.

---

## Lock Screen, Suspend and Resume

When the session is locked, Gala shows a black shield. On user activity, or on resume from suspend, Gala asks LightDM for a fresh greeter session, and the user unlocks there.

| Component | Patch | Problem fixed |
|---|---|---|
| Greeter | `fix-password-before-prompt.patch` | A password typed while the fingerprint reader was still waiting after resume was dropped, leaving the password field disabled |
| Gala | `fix-lock-screen-pointer-activity.patch` | Moving the mouse did not wake the lock screen |
| Gala | 🆕 `fix-greeter-start-during-suspend.patch` | Input just before suspend started a greeter while `user.slice` was frozen; that greeter's Gala aborted |
| Gala | 🆕 `fix-input-context-double-unref.patch` | Gala could hang at login with only the wallpaper showing |
| Gala | 🆕 `fix-greeter-work-area.patch` | The *Manual Login* button could end up off screen |
| LightDM | 🆕 `fix-wayland-session-vt-flash.patch` | A text console flashed between the greeter and the session |

The NixOS VM test suspends the machine, checks that the session locks and a new greeter appears, and unlocks it (see [NixOS VM Test](#nixos-vm-test)).

---

## Screen Brightness

Mutter 49 and later removed the GNOME Settings Daemon backlight interface. Pantheon 9 replaces it with a brightness interface in Gala, and this is now **upstream**:

| Layer | Component | State |
|---|---|---|
| Compositor | Gala 9.0.0 | Ships `io.elementary.gala.BrightnessManager` |
| Settings | Power plug 9.0.0 | Uses Gala's interface |
| Panel | Power indicator (2026-12-13) | Brightness patch dropped |

---

## Variable Refresh Rate (VRR)

VRR lets the display match its refresh rate to the rate at which frames are rendered, which reduces tearing and stutter in games and video.

VRR is available **only for fullscreen windows**, which is Mutter's upstream behaviour.

| Layer | Component | Change |
|---|---|---|
| Compositor | Mutter 51.2 | Upstream VRR, active while a fullscreen window is the scanout candidate |
| User interface | Display plug 9.0.0 | 🩹 Per-display VRR switch |

**Display plug: `feature-add-variable-refresh-rate-switch.patch`:**
- Adds a **Variable Refresh Rate** switch on VRR-capable monitors, which swaps between the fixed and variable version of the current mode
- Lists only refresh rates of the selected kind
- Keeps variable modes out of display mirroring

**Requirements:** a VRR-capable display (FreeSync, G-Sync Compatible or VESA Adaptive-Sync) and a GPU and driver that support VRR under Wayland.

---

## NixOS VM Test

The Pantheon VM test ([`nixos/tests/pantheon.nix`](https://github.com/amz-x/nixpkgs/blob/nixos-unstable-pantheon/nixos/tests/pantheon.nix)) boots a full Pantheon session in a virtual machine and checks that the main components work.

**Run it with:**
```bash
nix-build -A nixosTests.pantheon
```

**Changes since 2026-10-30:**
- `virtualisation.memorySize` raised from **2048 to 3072 MB**.
- The multitasking view subtest uses Gala 9's new D-Bus name, **`io.elementary.gala`** (was `org.pantheon.gala`).

**Subtests:**

| Subtest | What it checks |
|---|---|
| Greeter | Waits for `io.elementary.greeter` (spawned by Gala) and focuses the password box |
| Wayland session | The session is `Type=wayland`, `Desktop=pantheon-wayland`, started by LightDM with a valid `ttyN`, and no `Xorg` process runs |
| Multitasking view | Triggers it through `io.elementary.gala.PerformAction` |
| Contractor | **Extract Here** and **Compress** appear in the Files context menu and work through Contractor and File Roller |
| Open in Terminal | *Open in > Terminal* from Files adds a tab in the right folder to a running Terminal and brings it to the front |
| Remote Desktop | Turns on Remote Desktop in Sharing settings, sets a password, and logs in over RDP with FreeRDP (and fails with a wrong password) |
| Lock screen | Locks through `org.gnome.ScreenSaver.Lock` and checks `GetActive` returns `true` |
| Unlock | Moving the mouse brings up the fresh greeter; the password is entered |
| Suspend and resume | Runs `systemctl suspend`, then checks the session is locked and a new greeter session appears |
| Unlock after resume | Enters the password and checks the session is unlocked and the greeter exits |
| Gala coredumps | Checks Gala never crashed during the test |

> [!NOTE]
> The VM can't really sleep (virtio-fs doesn't support suspend, so the kernel aborts it), but logind still sends the `PrepareForSleep` signals that Gala locks and unlocks on, so the suspend and resume path is exercised.

**Current result:** `TODO` (passing / failing, and on which architectures)

---

## Known Limitations

- **40 of 77** packages still track **unstable git references**, so a future rebase onto newer upstream code may break builds or behaviour.
- **VRR is fullscreen only.**
- Granite 9 is built from git and still reports itself as `7.9.0-unstable`; there is no Granite 9 release yet.
- Gala has no in-session unlock UI; unlocking goes through a new LightDM greeter session.
- Suspend is tested in a VM where the kernel aborts the actual sleep; real hardware should still be checked by hand.
- The Greeter's fallback background is **hardcoded** to a store path.
- The Privacy indicator relies on a large downstream GTK4 port; upstream is still GTK3.
- Mail is still GTK3 and carries a Wayland tooltip workaround until its GTK4 port.
- Monitor is built conditionally with NVIDIA GPU support.
- Patches marked with an upstream PR link are backports or pending upstream review; the rest are downstream only.

---

## Testing and Feedback

When reporting an issue, please include:

1. The package name and the exact git commit or version
2. The `nixos-unstable-pantheon` commit you built from
3. Your GPU, driver and display model (especially for VRR, brightness or suspend issues)
4. Steps to reproduce the problem
5. Relevant logs, for example:
   ```bash
   journalctl -b --user | grep -iE 'gala|mutter|wingpanel|appcenter'
   ```
   For login and greeter problems, set `services.xserver.displayManager.lightdm.debug = true;` and check:
   ```bash
   journalctl -b -u display-manager.service
   ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/554381
