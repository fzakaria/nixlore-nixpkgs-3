From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WIP]: NixOS: (Jack / Pro) Audio Infrastructure
Date: Wed, 02 Dec 2020 11:32:36 +0000
Message-ID: <71283.c737173686@nixpkgs.nixlore.dev>
In-Reply-To: <71283@nixpkgs.nixlore.dev>
References: <71283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71283#issuecomment-737173686
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@moritzschaefer That wiki page looks great, thanks!
A few nitpicks:
- The second code block starts with ``imports = [ &lt;musnix&gt; ];``.
- Its is implied, but not mentioned to have ``hardware.pulseaudio.enable = true`` in your config.
- I'm on "nixos-unstable", and the new qjackctl preferences look a bit different.
- The new one also has an option "Enable JACK D-Bus interface", in addition to the regular "Enable D-Bus interface".
  When enabled, the "Sever Prefix" is greyed-out, and the pulse sink and source are created automatically.
  The downside is, that qjackctl can only start and not stop jack then.
- With or without "Enable JACK D-Bus interface", the sources and sinks seem to be destroyed automatically.
  Not sure if the "Execute script on shutdown" one-liner is needed. 

Otherwise it works great, running it now.
Unfortunately, my browser (qutebrowser) doesn't connect with pulse. If anyone has an idea why, lemme know.
