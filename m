From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pulseeffects can't find most of its plugins
Date: Sun, 28 Apr 2019 17:20:04 +0000
Message-ID: <60383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60383
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using the latest `pulseeffects` from `master` and it works fine, mostly. I notice the following errors during start-up, though:

~~~
.pulseeffects-w[7916]: limiter plugin was not found!
.pulseeffects-w[7916]: filter plugin was not found!
.pulseeffects-w[7916]: reverb plugin was not found!
.pulseeffects-w[7916]: bass_enhancer plugin was not found!
.pulseeffects-w[7916]: exciter plugin was not found!
.pulseeffects-w[7916]: multiband_compressor plugin was not found!
.pulseeffects-w[7916]: gate plugin was not found!
.pulseeffects-w[7916]: multiband_gate plugin was not found!
.pulseeffects-w[7916]: deesser plugin was not found!
.pulseeffects-w[7916]: stereo_tools plugin was not found!
.pulseeffects-w[7916]: limiter plugin was not found!
.pulseeffects-w[7916]: filter plugin was not found!
.pulseeffects-w[7916]: reverb plugin was not found!
.pulseeffects-w[7916]: gate plugin was not found!
.pulseeffects-w[7916]: deesser plugin was not found!
.pulseeffects-w[7916]: multiband_compressor plugin was not found!
.pulseeffects-w[7916]: multiband_gate plugin was not found!
.pulseeffects-w[7916]: unable to send notifications through org.freedesktop.Notifications: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.Notifications was not provided by any .service files
~~~

Looking at the build it seems like all recommended dependencies are there so it doesn't seem likely that those plugins weren't built, no? But why are they missing at run-time? And why are others (like the equalizer) *not* missing?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60383
