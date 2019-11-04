From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupdmgr Failed to connect to daemon: Error calling StartServiceByName for org.freedesktop.fwupd:
Date: Mon, 04 Nov 2019 12:39:13 +0000
Message-ID: <72775.c549335287@nixpkgs.nixlore.dev>
In-Reply-To: <72775@nixpkgs.nixlore.dev>
References: <72775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72775#issuecomment-549335287
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fwupd requires a global DBus service so it needs to be added to `services.dbus.packages` in addition to `environment.systemPackages`.the module does that for you.
