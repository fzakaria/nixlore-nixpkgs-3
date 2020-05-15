From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gimp: No module named gtk / plugins do not work
Date: Fri, 15 May 2020 11:44:26 +0000
Message-ID: <87883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87883
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
GIMP uses Python and GTK+ for e.g. plugins. But GIMP in the NixOS-GIMP-package cannot find the Python-gtk-module:
```$ gimp
Traceback (most recent call last):
  File "/nix/store/zwx9z7swgc2da2zvfvgr6v4mf6l14qml-gimp-2.10.14/lib/gimp/2.0/plug-ins/spyro_plus/.spyro_plus.py-wrapped", line 23, in <module>
    import gimpui
  File "/nix/store/6z3xqybj1530gvp6vcq9f4r6xlq1gzbc-gimp-with-plugins-2.10.14/lib/gimp/2.0/python/gimpui.py", line 33, in <module>
    import gtk, gobject, gimp, gimpcolor
ImportError: No module named gtk
...
```
GIMP itself starts, but e.g. some plugins cannot be used, e.g. `Filter -> Enhance -> Heal selection...`. When selecting this plugin, nothing happens, and the following error is shown in the console (again):
```
Traceback (most recent call last):
  File "/nix/store/6z3xqybj1530gvp6vcq9f4r6xlq1gzbc-gimp-with-plugins-2.10.14/lib/gimp/2.0/python/gimpfu.py", line 853, in _run
    res = _interact(proc_name, params[1:])
  File "/nix/store/6z3xqybj1530gvp6vcq9f4r6xlq1gzbc-gimp-with-plugins-2.10.14/lib/gimp/2.0/python/gimpfu.py", line 372, in _interact
    import gimpui
  File "/nix/store/6z3xqybj1530gvp6vcq9f4r6xlq1gzbc-gimp-with-plugins-2.10.14/lib/gimp/2.0/python/gimpui.py", line 33, in <module>
    import gtk, gobject, gimp, gimpcolor
ImportError: No module named gtk
```
**To Reproduce**
Steps to reproduce the behavior:
1. Install GIMP.
2. Start GIMP.
3. Look at the error-messages.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.39, NixOS, 20.03.1795.d6c1b566b77 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1795.d6c1b566b77"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87883
