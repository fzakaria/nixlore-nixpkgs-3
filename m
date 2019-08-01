From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: google-chrome can't read alsa.conf / audio playback fails
Date: Thu, 01 Aug 2019 13:35:35 +0000
Message-ID: <65725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65725
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

google-chrome can't read alsa.conf, presumably because of Chrome/Chromium's audio sandbox. Chromium in nixpkgs [gets patched](https://github.com/NixOS/nixpkgs/blob/d834a4a4fa50960a5ceb631f7bb0b19d067f6916/pkgs/applications/networking/browsers/chromium/common.nix#L175-L184) to support the `/nix/store/...` paths needed for ALSA.

On my machine that requires dmix (specified in alsa.conf), I usually do not hear audio output in Chrome.

**To Reproduce**
Steps to reproduce the behavior:
1. On NixOS master, install `google-chrome` and run `google-chrome-stable`
2. Observe:

```
ALSA lib conf.c:3956:(snd_config_update_r) Cannot access file /nix/store/ykkyj86i3hdnb47wa49kvrwjwh7amdzz-alsa-lib-1.1.9/share/alsa/alsa.conf
ALSA lib conf.c:3956:(snd_config_update_r) Cannot access file /nix/store/ykkyj86i3hdnb47wa49kvrwjwh7amdzz-alsa-lib-1.1.9/share/alsa/alsa.conf
ALSA lib conf.c:3956:(snd_config_update_r) Cannot access file /nix/store/ykkyj86i3hdnb47wa49kvrwjwh7amdzz-alsa-lib-1.1.9/share/alsa/alsa.conf
ALSA lib pcm.c:2635:(snd_pcm_open_noupdate) Unknown PCM default
[10914:10914:0801/132524.153092:ERROR:alsa_util.cc(204)] PcmOpen: default,No such file or directory
ALSA lib conf.c:3956:(snd_config_update_r) Cannot access file /nix/store/ykkyj86i3hdnb47wa49kvrwjwh7amdzz-alsa-lib-1.1.9/share/alsa/alsa.conf
ALSA lib pcm.c:2635:(snd_pcm_open_noupdate) Unknown PCM plug:default
[10914:10914:0801/132524.153269:ERROR:alsa_util.cc(204)] PcmOpen: plug:default,No such file or directory

```

**Expected behavior**

Working audio

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.62-hardened, NixOS, 19.09.git.cd22d6f (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `""`
 - nixpkgs: `/var/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65725
