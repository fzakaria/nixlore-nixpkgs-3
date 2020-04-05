From: "mebubo" <mebubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 B+ doesn't boot on kernel 5.4.23
Date: Sun, 05 Apr 2020 14:21:29 +0000
Message-ID: <82455.c609423999@nixpkgs.nixlore.dev>
In-Reply-To: <82455@nixpkgs.nixlore.dev>
References: <82455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82455#issuecomment-609423999
X-GitHub-Login: mebubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Observation:

- if I reboot into a 5.4 from a powered-up state (either by unplugging the power for a second, or by issuing a reboot command), the display always gets stuck on 'Starting kernel...' (but it actually boots fine)
- if I unplug the pi, let it and the power supply cool down, and then boot directly into 5.4, the HDMI is initialized correctly

The above is also true for 5.5 and 5.6 from nixos-unstable.

Perhaps this issue may have something to do with power, temperature, dynamic frequency scaling etc.
