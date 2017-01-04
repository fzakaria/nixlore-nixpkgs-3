From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseaudio nixos: do not force start pulseaudio.service and use upstream units
Date: Wed, 04 Jan 2017 08:12:45 +0000
Message-ID: <21633.c270315894@nixpkgs.nixlore.dev>
In-Reply-To: <21633@nixpkgs.nixlore.dev>
References: <21633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21633#issuecomment-270315894
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did indeed add those changes. #14395 enabled pulseaudio to run as a proper systemd user service which is perfectly fine. Always running it however, is not so fine...

As for the DISPLAY part, I don't think we need this - the solution to the error in #15840 is not to set the variable as the pulseaudio service should never be spawning dbus. That however is no longer relevant when it is run from systemd.
