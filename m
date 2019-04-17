From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/light: add control options
Date: Wed, 17 Apr 2019 15:40:44 +0000
Message-ID: <59742.c484144673@nixpkgs.nixlore.dev>
In-Reply-To: <59742@nixpkgs.nixlore.dev>
References: <59742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59742#issuecomment-484144673
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc

> The saving / restoring GC code doesn't belong, as systemd handles that for us.

I don't see how that applies to this module. systemd has timesync or whatever, but we have ntp and chrony modules, systemd has resolved or whatever, but we still have dhcpcd and dnsmasq, it has networkd but we have scripted networking.

This provides an alternative to systemd backlight without non-configurable defaults given by the God himself, which is the whole point.

> The device path seem reasonable in the context of keybindings, but keybindings enshrined in the module also seems off-topic for NixOS's services.
>
> Defining keybindings in the core of NixOS is essentially building a desktop environment in our services. Our services should be lighter and more generic. These settings should be in documentation, examples, or NUR.

By that logic you should remove a lot of NixOS modules, e.g, from the top of my head ./nixos/modules/services/web-servers/lighttpd/cgit.nix enshrines cgit URLs, most modules enshrine common /var and /run paths, we enshrine most uids and usernames, etc etc.

I don't see any technical arguments against enshrining good defaults if the actual value does not really matter or you can configure and/or disable them easily, which, btw, this module does and systemd builtin does not.

@gnidorah

I plan to adopt this to SLNOS notchb branch anyways, so do not get discouraged. If you finish it, I'll take it (and if you don't, I'll take it and finish it myself later).
