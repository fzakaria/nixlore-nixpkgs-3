From: "ruediger" <ruediger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE and PulseAudio Not Working
Date: Sat, 29 Nov 2014 19:50:42 +0000
Message-ID: <5180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5180
X-GitHub-Login: ruediger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to use KDE4 with PulseAudio but I won't get any sound. PulseAudio works fine with non-KDE applications, such as MPlayer, Flash, Steam. But if I try to use the test function in the "Device Preference" or "Audio Hardware Setup" sections in the Multimedia setting, I don't hear any sound. If run Clementine it crashes as soon as I try to play an audio file with the message

```
(clementine:7560): GStreamer-CRITICAL **: gst_object_unref: assertion 'object != NULL' failed
```

I have tried using the vlc back end but the results are the same.  I'm not sure if gstreamer even comes with pulse support.  If I try

```
$ gst-inspect pulsesink
No such element or plugin 'pulsesink'
```

I'm using

```
$ nixos-version
14.11pre52840.c347f1c (Caterpillar)
```

but it has been broken for a while (not sure if it ever worked for me). The option `hardware.pulseaudio.enable` is set to `true`.

Another user confirmed the same behavior on IRC.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5180
