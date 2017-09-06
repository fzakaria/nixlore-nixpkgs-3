From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling networking.networkmanager introduces 5s pause during boot
Date: Wed, 06 Sep 2017 05:53:14 +0000
Message-ID: <28987.c327382256@nixpkgs.nixlore.dev>
In-Reply-To: <28987@nixpkgs.nixlore.dev>
References: <28987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28987#issuecomment-327382256
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to ```man nss-resolve```:

```
DNS queries are always routed via systemd-resolved(8) if it is running, but are routed to nss-dns if this service is not available.
```

I'm wondering if this "check for systemd-resolved" happens over dbus.

@pbogdan, can you try setting this:

```
services.dbus.socketActivated = true;
```
