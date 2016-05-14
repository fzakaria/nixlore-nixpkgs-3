From: "igsha" <igsha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] i3pystatus: fix libpulseaudio
Date: Sat, 14 May 2016 17:01:57 +0000
Message-ID: <15460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15460
X-GitHub-Login: igsha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix problem with wrong library path to libpulseaudio. Now `i3pystatus` can start without errors about pulseaudio.
Tested locally:

``` bash
[19:58] igor@igor-pc nixpkgs (i3pystatus-fix *) $ /run/user/1000/nox-review-nzacujtx/result/bin/i3pystatus-python-interpreter ~/.config/i3/status-config.py 
{"click_events": true, "version": 1}
[
[{"name": "i3pystatus.keyboard_locks.Keyboard_locks", "instance": "140229341230136", "markup": "none", "full_text": " NUM "}, {"name": "i3pystatus.shell.Shell", "instance": "140229280843368", "markup": "none", "full_text": "US"}, {"name": "i3pystatus.pulseaudio.PulseAudio", "instance": "140229280845104", "markup": "none", "full_text": "\u266a: 20"}, {"markup": "none", "name": "i3pystatus.disk.Disk", "instance": "140229306259552", "urgent": false, "full_text": "41.14% (23.68 GiB)"}, {"markup": "none", "name": "i3pystatus.load.Load", "instance": "140229280593400", "urgent": false, "full_text": "0.41 0.59 0.81"}, {"name": "i3pystatus.weather.Weather", "instance": "140229329923096", "color": "#FFCC00", "markup": "none", "full_text": "16\u00b0C \u2600"}, {"markup": "none", "name": "i3pystatus.clock.Clock", "instance": "140229328124616", "urgent": false, "full_text": "Sat May 14 19:58"}]
,[{"name": "i3pystatus.keyboard_locks.Keyboard_locks", "instance": "140229341230136", "markup": "none", "full_text": " NUM "}, {"name": "i3pystatus.shell.Shell", "instance": "140229280843368", "markup": "none", "full_text": "US"}, {"name": "i3pystatus.pulseaudio.PulseAudio", "instance": "140229280845104", "markup": "none", "full_text": "\u266a: 20"}, {"markup": "none", "name": "i3pystatus.disk.Disk", "instance": "140229306259552", "urgent": false, "full_text": "41.14% (23.68 GiB)"}, {"markup": "none", "name": "i3pystatus.load.Load", "instance": "140229280593400", "urgent": false, "full_text": "0.41 0.59 0.81"}, {"name": "i3pystatus.weather.Weather", "instance": "140229329923096", "color": "#FFCC00", "markup": "none", "full_text": "16\u00b0C \u2600"}, {"markup": "none", "name": "i3pystatus.clock.Clock", "instance": "140229328124616", "urgent": false, "full_text": "Sat May 14 19:58"}]
,[{"name": "i3pystatus.keyboard_locks.Keyboard_locks", "instance": "140229341230136", "markup": "none", "full_text": " NUM "}, {"name": "i3pystatus.shell.Shell", "instance": "140229280843368", "markup": "none", "full_text": "US"}, {"name": "i3pystatus.pulseaudio.PulseAudio", "instance": "140229280845104", "markup": "none", "full_text": "\u266a: 20"}, {"markup": "none", "name": "i3pystatus.disk.Disk", "instance": "140229306259552", "urgent": false, "full_text": "41.14% (23.68 GiB)"}, {"markup": "none", "name": "i3pystatus.load.Load", "instance": "140229280593400", "urgent": false, "full_text": "0.41 0.59 0.81"}, {"name": "i3pystatus.weather.Weather", "instance": "140229329923096", "color": "#FFCC00", "markup": "none", "full_text": "16\u00b0C \u2600"}, {"markup": "none", "name": "i3pystatus.clock.Clock", "instance": "140229328124616", "urgent": false, "full_text": "Sat May 14 19:58"}]
```
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15460
base-commit: b596fd4a429b21658ec792471b1b2ebcb67ca2d2
