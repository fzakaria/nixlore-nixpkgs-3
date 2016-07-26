From: "sorpaas" <sorpaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: IBus Doesn't Work with Gnome
Date: Tue, 26 Jul 2016 17:02:24 +0000
Message-ID: <17277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17277
X-GitHub-Login: sorpaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

IBus does not work together with gnome.
### Steps to reproduce

Enable ibus and gnome in the config file:
```
  services.xserver.desktopManager.gnome3.enable = true;
  services.xserver.displayManager.gdm.enable = true;
  i18n.inputMethod.enabled = "ibus";
  i18n.inputMethod.ibus.engines = with pkgs.ibus-engines; [ anthy hangul libpinyin m17n mozc table table-others ];
```
Rebuild, and run `ibus-setup` results in this error:
```
Traceback (most recent call last):
  File "/nix/store/jp7n999igwwx0593z4i4jk07fjj41x0q-ibus-1.5.13/share/ibus/setup/main.py", line 556, in <module>
    setup = Setup()
  File "/nix/store/jp7n999igwwx0593z4i4jk07fjj41x0q-ibus-1.5.13/share/ibus/setup/main.py", line 110, in __init__
    self.__init_ui()
  File "/nix/store/jp7n999igwwx0593z4i4jk07fjj41x0q-ibus-1.5.13/share/ibus/setup/main.py", line 269, in __init_ui
    self.__checkbutton_auto_start.set_active(self.__is_auto_start())
  File "/nix/store/jp7n999igwwx0593z4i4jk07fjj41x0q-ibus-1.5.13/share/ibus/setup/main.py", line 512, in __is_auto_start
    "share/applications/ibus.desktop")
  File "/nix/store/g12rmkz0a8j6sd3h0sw3zm4a57f29vmi-python3-3.5.2/lib/python3.5/posixpath.py", line 89, in join
    genericpath._check_arg_types('join', a, *p)
  File "/nix/store/g12rmkz0a8j6sd3h0sw3zm4a57f29vmi-python3-3.5.2/lib/python3.5/genericpath.py", line 143, in _check_arg_types
    (funcname, s.__class__.__name__)) from None
TypeError: join() argument must be str or bytes, not 'NoneType'
```
## Technical details
- System: 16.09.git.5e5a413 (Flounder) (Merged from nixos-unstable channel 3badad811c600db9867f15a326efa69898299099)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09.git.5e5a413

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17277
