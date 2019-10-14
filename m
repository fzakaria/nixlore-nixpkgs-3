From: "madhukar93" <madhukar93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Brightness control broken in kde plasma on master
Date: Mon, 14 Oct 2019 05:52:05 +0000
Message-ID: <71102.c541510784@nixpkgs.nixlore.dev>
In-Reply-To: <71102@nixpkgs.nixlore.dev>
References: <71102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71102#issuecomment-541510784
X-GitHub-Login: madhukar93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`journalctl -xb | grep brightness`
```
Oct 10 13:44:00 blackbox kernel: thinkpad_acpi: This ThinkPad has standard ACPI backlight brightness control, supported by the ACPI video driver
Oct 10 13:44:00 blackbox kernel: thinkpad_acpi: Disabling thinkpad-acpi brightness events by default...
Oct 10 13:45:30 blackbox xsession[2291]: invalid metadata "/run/current-system/sw/lib/qt-5.12.3/plugins/powerdevilkeyboardbrightnesscontrolaction_config.so"
Oct 10 13:45:30 blackbox xsession[2291]: invalid metadata "/run/current-system/sw/lib/qt-5.12.3/plugins/powerdevilbrightnesscontrolaction_config.so"
Oct 10 13:45:31 blackbox xsession[2291]: powerdevil: Falling back to helper to get brightness
Oct 10 13:45:31 blackbox xsession[2291]: powerdevil: current screen brightness value:  318
```
Don't see the DBus error after installing the package.
Invalid metadata error persists, though I don't see what effect they're having
