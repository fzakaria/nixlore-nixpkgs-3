From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] [WIP] plasma5: 5.17.5 -> 5.18.5
Date: Mon, 31 Aug 2020 15:31:28 +0000
Message-ID: <84542.c683852861@nixpkgs.nixlore.dev>
In-Reply-To: <84542@nixpkgs.nixlore.dev>
References: <84542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84542#issuecomment-683852861
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am investigating the GTK theme issue now. My first guess is that it is due to the missing dependency on `xsettingsd`.

Actually, it has nothing to do with `kde-gtk-config` at all. It seems that `kded` is not running, or at least `systemsettings` cannot connect to it. I discovered this when I tried to configure `Background Services`.

EDIT: I have lots of messages like this in `dmesg`:

```
traps: .kded5-wrapped[4407] trap int3 ip:7fe761ac13f5 sp:7fff84dabe00 error:0 in libglib-2.0.so.0.6400.4[7fe761a87000+81000]
```

So I guess `kded` is segfaulting?
