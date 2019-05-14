From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modemmanager systemd service missing?
Date: Tue, 14 May 2019 15:43:04 +0000
Message-ID: <11197.c492293564@nixpkgs.nixlore.dev>
In-Reply-To: <11197@nixpkgs.nixlore.dev>
References: <11197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11197#issuecomment-492293564
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, found a workaround, invoke this as part of my session start:
```
dbus-send --system --dest=org.freedesktop.ModemManager1 --print-reply /org/freedesktop/ModemManager1 org.freedesktop.DBus.Introspectable.Introspect
```
Not really nice though, I think it would be nice to have an `option` to unconditionally launch the service on boot.
