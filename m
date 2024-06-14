From: "guttermonk" <guttermonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus-daemon expects a user "pulse", but it does not exist
Date: Fri, 14 Jun 2024 00:46:03 +0000
Message-ID: <79220.c2167014841@nixpkgs.nixlore.dev>
In-Reply-To: <79220@nixpkgs.nixlore.dev>
References: <79220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79220#issuecomment-2167014841
X-GitHub-Login: guttermonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not an expert on pulseaudio or anything, but the user "pulse" may just be there to run the system wide pulseaudio server. It doesn't seem to be causing any fatal errors, so I'm speculating that these are just warnings based on these two references:
[https://nlewo.github.io/nixos-manual-sphinx/generated/options-db.xml.html#hardware-pulseaudio-systemwide](https://nlewo.github.io/nixos-manual-sphinx/generated/options-db.xml.html#hardware-pulseaudio-systemwide)
[https://www.freedesktop.org/wiki/Software/PulseAudio/Documentation/User/SystemWide/](https://www.freedesktop.org/wiki/Software/PulseAudio/Documentation/User/SystemWide/)


The first link warns "Don’t enable this option unless you know what you are doing." So I think I'll just ignore the dbus messages for now since my audio is working fine.
