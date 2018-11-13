From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DynamicUser is broken
Date: Tue, 13 Nov 2018 10:36:22 +0000
Message-ID: <50273.c438217921@nixpkgs.nixlore.dev>
In-Reply-To: <50273@nixpkgs.nixlore.dev>
References: <50273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50273#issuecomment-438217921
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use `busctl` and watch for dbus calls named `LookupDynamicUserByName` to the `org.freedesktop.systemd1.Manager` service

https://github.com/systemd/systemd/blob/master/src/nss-systemd/nss-systemd.c#L190
