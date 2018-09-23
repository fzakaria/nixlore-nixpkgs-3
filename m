From: "SupraSummus" <SupraSummus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Network bridge setup fails on boot
Date: Sun, 23 Sep 2018 12:06:42 +0000
Message-ID: <30225.c423811703@nixpkgs.nixlore.dev>
In-Reply-To: <30225@nixpkgs.nixlore.dev>
References: <30225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30225#issuecomment-423811703
X-GitHub-Login: SupraSummus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@falsifian no. My wifi is currently made by commercial, closed-source AP... this is my little hypocrisy ;-)

However, I found some commented lines in my config, which may be related to the issue. Take a look at last two lines.

```
  #services.hostapd = {
  #  enable = true;
  #  interface = "wlp2s0";
  #  ssid = "test";
  #  wpaPassphrase = "12345678";
  #  extraConfig = ''
  #    bridge=lan
  #  '';
  #};
  #systemd.services.hostapd.wants = ["lan-netdev.service"];
  #systemd.services.lan-netdev.before = ["hostapd.service"];
```

I remember battling with order the services are started, but I can't recall if the last two lines were enough.
