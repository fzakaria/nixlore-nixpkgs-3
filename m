From: "ruediger" <ruediger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE and PulseAudio Not Working
Date: Tue, 06 Jan 2015 15:00:37 +0000
Message-ID: <5180.c68875530@nixpkgs.nixlore.dev>
In-Reply-To: <5180@nixpkgs.nixlore.dev>
References: <5180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5180#issuecomment-68875530
X-GitHub-Login: ruediger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have `15.05pre54730.cbe467e (Caterpillar)` now and `gst-inspect pulsesink` finds the `pulsesink`. Clementine plays audio without crashing. However it seems KDE itself still doesn't work. At least when I try to test my configuration in the "Multimedia" Settings I either won't get any audio or I get a Segfault.  Sadly there are no debug symbols installed (is there a way to install external debug symbols on NixOS?) and thus the backtrace is not very useful:

```
Application: System Settings (systemsettings), signal: Segmentation fault
[Current thread is 1 (process 4048)]

Thread 1 (process 4048):
#0  0x00007f6e72c30f7c in ?? ()
#1  0x0000000000000000 in ?? ()
```

I'm not sure if this is a bug in the systemsettings or an issue in Phonon. I'll be glad to provide any further information.
