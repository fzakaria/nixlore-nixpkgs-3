From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brightnessctl: Add systemd support
Date: Mon, 10 Feb 2020 22:23:30 +0000
Message-ID: <79663.c584387517@nixpkgs.nixlore.dev>
In-Reply-To: <79663@nixpkgs.nixlore.dev>
References: <79663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79663#issuecomment-584387517
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli since the systemd-logind API is used as a fallback option it could make a difference in some special cases (e.g. `$DBUS_SESSION_BUS_ADDRESS` not set, via SSH, not a valid local logind session - but I haven't testet this and this wouldn't be a normal setup). But in normal cases it should work as expected, so it should be fine I guess.

I've added a commit to remove the module (or should we deprecate it more gracefully with only a warning for now?).
