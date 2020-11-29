From: "6AA4FD" <6AA4FD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WIP]: NixOS: (Jack / Pro) Audio Infrastructure
Date: Sun, 29 Nov 2020 04:55:34 +0000
Message-ID: <71283.c735343428@nixpkgs.nixlore.dev>
In-Reply-To: <71283@nixpkgs.nixlore.dev>
References: <71283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71283#issuecomment-735343428
X-GitHub-Login: 6AA4FD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can someone please post a complete sound configuration for using Jack, with QJackCtrl, etc, possibly with support for multiple input and output devices? I'm in a place right now where I just feel there is no hope for me :)

[
I'll throw my configuration into the hat as well.](https://gitlab.com/6AA4FD/stow/-/blob/master/Nix/modules/audio/default.nix) None of the kernel patches going, but I have pulse and jack working in concert. The way I do it is a dbus-launched jack, launched with jack_control, and the module-jack-sink. You can also see that pulse has been modified to only start after jack has, so it will always be able to connect. After switching to 20.09, unfortunately, I have had some stability issues with pulse, and I have had to restart it occasionally.
I would strongly recommend such a configuration over the standard strategy of switching back and forth for a home user like me, I have enough trouble finding motivation to practice an instrument or write a song without adding 5 minutes of setup time.
