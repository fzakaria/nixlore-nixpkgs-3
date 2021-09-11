From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 19.09 upgrade may change network interface naming
Date: Sat, 11 Sep 2021 22:05:50 +0000
Message-ID: <71086.c917492247@nixpkgs.nixlore.dev>
In-Reply-To: <71086@nixpkgs.nixlore.dev>
References: <71086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71086#issuecomment-917492247
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way to do this is documented in `nixos/doc/manual/configuration/renaming-interfaces.xml` - You can either use `networking.usePredictableInterfaceNames = false`, create something in `systemd.network.links`, or use a plain udev rule.
