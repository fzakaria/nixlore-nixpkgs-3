From: "izuk" <izuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plex: EasyAudioEncoder binary has the wrong linker
Date: Thu, 04 May 2017 16:44:50 +0000
Message-ID: <25502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25502
X-GitHub-Login: izuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After installing plex, things go well until I try to play a video with AC3 audio.  Then I see this in the logs:

```
May 04, 2017 07:04:35.000 [0x7f12203fd700] ERROR - [Transcoder] [ac3_eae @ 0x28e5a60] EAE timeout! EAE not running, or wrong folder? Could not read '/tmp/pms-88462e58-7912-4406-8d29-ddd80a432a67/EasyAudioEncoder/Convert to WAV (to 8ch or less)/2xsve3k7i5bkyahzcpgco9a4_8725-1-2.wav'
May 04, 2017 07:04:35.000 [0x7f120ffed700] ERROR - [Transcoder] [ac3_eae @ 0x28e5a60] error reading output
May 04, 2017 07:04:35.001 [0x7f12187fe700] ERROR - [Transcoder] Error while decoding stream #0:1: Input/output error
```

The problem is that somewhere in the install process the EasyAudioEncoder binary was installed with the wrong linker:

```
$ file "/var/lib/plex/Plex Media Server/Codecs/EasyAudioEncoder-133-linux-ubuntu-x86_64/EasyAudioEncoder/EasyAudioEncoder"
/var/lib/plex/Plex Media Server/Codecs/EasyAudioEncoder-133-linux-ubuntu-x86_64/EasyAudioEncoder/EasyAudioEncoder: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /lib64/ld-linux-x86-64.so.2, for GNU/Linux 2.4.0, stripped, with debug_info
```

### Steps to reproduce

Play a video with AC3 audio, that triggers audio transcoding.  Then look in the PMS log in /var/lib/plex.

## Technical details

* System: 17.09pre106916.c5badb123a (Hummingbird)
* Nix version: nix-env (Nix) 1.11.9
* Nixpkgs version: 17.09pre106916.c5badb123a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25502
