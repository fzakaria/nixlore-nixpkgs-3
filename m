From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Zotero cannot open file chooser dialog
Date: Sun, 29 Mar 2020 17:05:25 +0000
Message-ID: <83699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83699
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Zotero crashes whenever it tries to open the file chooser (e.g. when you try to install addons, or add a file to a reference), complaining that no GSettings schemas are installed on the system:

```
(zotero:17678): GLib-GIO-ERROR **: 17:57:10.802: No GSettings schemas are installed on the system
/nix/store/r4b8x5x7v3cb40cnlg5zwi0kdc1cw2rm-zotero-5.0.83/bin/.zotero-wrapped: line 13: 17678 Trace/breakpoint trap   (core dumped) "$CALLDIR/zotero-bin" -app "$CALLDIR/application.ini" "$@"
```

**To Reproduce**
Steps to reproduce the behavior:
1. Run Zotero
2. Tools -> Add-ons
3. In the new window, click the settings cog -> Install Add-on From File...
4. Crash

**Expected behavior**
Zotero opens the file chooser dialog (from Gtk3)

**Additional context**
I am only running xmonad with no desktop environment, which might explain why `$GSETTINGS_SCHEMA_DIR` is unset - the problem is that it's looking for `org.gtk.Settings.FileChooser`. As a workaround, one can set the value of `GSETTINGS_SCHEMA_DIR` to `${gtk3}/share/gsettings-schemas/gtk+3-3.24.14/glib-2.0/schemas/`.
Glancing at the Zotero's nixexpr, it's using `wrapGAppsHook` and `gtk3` is listed as a build input, so I'm not sure why this is happening.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.25, NixOS, 20.09.git.1752a52e1ec (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-20.09pre217537.d96bd3394b7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: zotero
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83699
