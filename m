From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: switchboard crash when click on "Security & Privacy"
Date: Sun, 21 Apr 2019 20:40:23 +0000
Message-ID: <59984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59984
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
[davidak@X230:~]$ io.elementary.switchboard

** (.io.elementary.switchboard-wrapped_:7560): CRITICAL **: 22:38:13.259: polkit_unix_process_set_property: assertion 'val != -1' failed

** (.io.elementary.switchboard-wrapped_:7560): CRITICAL **: 22:38:13.325: file /build/source/src/Views/LockPanel.vala: line 33: uncaught error: Failed to open file “/nix/store/79n8yx4gzhz0wbp6arwqhzcxq9k5i22f-light-locker-1.9.0/share/gsettings-schemas/light-locker-1.9.0/glib-2.0/schemas/gschemas.compiled”: open() failed: No such file or directory (g-file-error-quark, 4)

(.io.elementary.switchboard-wrapped_:7560): GLib-GIO-CRITICAL **: 22:38:13.325: g_settings_schema_source_lookup: assertion 'source != NULL' failed

(.io.elementary.switchboard-wrapped_:7560): GLib-GIO-CRITICAL **: 22:38:13.325: g_settings_new_full: assertion 'schema != NULL' failed
Segmentation fault
```

### Steps to reproduce

1. open switchboard
2. click on "Security & Privacy"
3. :boom: 

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.36, NixOS, 19.03.172311.454eea84a75 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(davidak): `""`
 - channels(root): `"nixos-19.03.172311.454eea84a75, nixos-hardware, nixos-unstable-19.09pre175916.1fc591f9a5b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59984
