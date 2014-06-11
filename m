From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: upower -d reporting 0% battery
Date: Wed, 11 Jun 2014 07:26:43 +0000
Message-ID: <2884.c45710092@nixpkgs.nixlore.dev>
In-Reply-To: <2884@nixpkgs.nixlore.dev>
References: <2884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2884#issuecomment-45710092
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found an issue: I can no longer suspend :sweat_smile: 

upowerd is running, no issues in the log, but it is not on DBus. It should be listening on org.freedesktop.UPower - nothing there.

The man page says that normally dbus-daemon should be doing the listening, but that doesn't seem to be the case.
