From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] DisplayLink driver and module
Date: Sat, 27 Aug 2016 21:18:28 +0000
Message-ID: <18041.c242941412@nixpkgs.nixlore.dev>
In-Reply-To: <18041@nixpkgs.nixlore.dev>
References: <18041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18041#issuecomment-242941412
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've add `modesetting` added since I mentioned it [here](https://github.com/NixOS/nixpkgs/pull/18041#issuecomment-242939263).

Nothing plugged in, no service running.

```
chris@renzo ~> xrandr --listproviders
Providers: number : 2
Provider 0: id: 0x47 cap: 0x2, Sink Output crtcs: 3 outputs: 5 associated providers: 0 name:modesetting
Provider 1: id: 0x2ae cap: 0x2, Sink Output crtcs: 1 outputs: 1 associated providers: 0 name:modesetting
```

`strace /nix/store/4b8pl58v6619ns5il393ibiq7pf1gyls-displaylink-1.1.62/bin/DisplayLinkManager 2>&1 | grep "\-1" > /tmp/strace`

Plugged in device.

```
chris@renzo ~> xrandr --listproviders
Providers: number : 2
Provider 0: id: 0x47 cap: 0x2, Sink Output crtcs: 3 outputs: 5 associated providers: 0 name:modesetting
Provider 1: id: 0x2ae cap: 0x2, Sink Output crtcs: 1 outputs: 1 associated providers: 0 name:modesetting
```

Stopped service.

[Strace output](https://gist.github.com/chris-martin/26504b0e34dd8893418561c3bcbe897f)
