From: "nosewings" <nosewings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localtimed fails to set time zone
Date: Mon, 31 Jul 2023 07:46:54 +0000
Message-ID: <68489.c1657847948@nixpkgs.nixlore.dev>
In-Reply-To: <68489@nixpkgs.nixlore.dev>
References: <68489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68489#issuecomment-1657847948
X-GitHub-Login: nosewings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've at least partially figured out what's causing the "Failed to set timezone" error. It seems to be a permission error, or at least related to one. `localtimed` is being run as user `localtimed`, but it needs to be running as root. To confirm, the error message is coming from [this file](https://github.com/Stebalien/localtime/blob/master/localtimed.go), when making a dbus call to `org.freedesktop.timedate1.SetTimezone`. You can emulate this call via the following line:

    dbus-send --system --print-reply --type=method_call --dest='org.freedesktop.timedate1' '/org/freedesktop/timedate1' 'org.freedesktop.timedate1.SetTimezone' string:"America/Chicago" boolean:false

When run as root, this call succeeds for me. But if I run it as `localtimed` (via `sudo -u localtimed`), I get a permission error.

Weirdly, though, this only happens on _one_ of my systems. On the other one, running the command as `localtimed` works just fine.
