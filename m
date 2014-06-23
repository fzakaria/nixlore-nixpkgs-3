From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adjusting screen brightness in GNOME 3.12 causes endless password prompt loop
Date: Mon, 23 Jun 2014 17:06:58 +0000
Message-ID: <2908.c46872930@nixpkgs.nixlore.dev>
In-Reply-To: <2908@nixpkgs.nixlore.dev>
References: <2908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2908#issuecomment-46872930
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman: Issue solved!

Turns out that this only happens in the time between "nixos-rebuild switch" (from 3.10 to 2.12) and until a reboot (or possibly a re-login). So not really a "gnome 3.12" bug, but more of a "nixos-switch sometimes has some unfortunate side-effects" bug. After I rebooted, I could move the screen brightness slider with no password prompt.

Also, it was not really an "endless loop". When moving the slider the system generates lots of events, and for each event GNOME runs "pkexec ..." askin for password (blocking). All I had to do was press escape 20+ times to get back to my desktop. :-)

And it works without adding gnome3_12.gnome_settings_daemon to environment.systemPackages.
