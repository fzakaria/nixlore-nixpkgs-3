From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add the FQDN and hostname to /etc/hosts
Date: Sat, 23 May 2020 12:56:56 +0000
Message-ID: <76542.c633048200@nixpkgs.nixlore.dev>
In-Reply-To: <76542@nixpkgs.nixlore.dev>
References: <76542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76542#issuecomment-633048200
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can't know all "public IP adresses" at configuration time anyways, as they can also be provided dynamically via DHCP or router advertisements.

Mapping hostname and fqdn to `127.0.0.1` (anything in `127.0.0.0/8` really) and `::1` should be fine. That's also what `nss-myhostname` is mostly doing (except they map to `127.0.0.2` and don't handle the fqdn in all cases)

In NixOS, we already do have `nss-resolve` enabled if `services.resolved.enable = true;`. In these cases, you'd see `hosts: … resolve` in `/etc/nsswitch.conf`.

However, I still think keeping `nss-myhostname` is useful - There's valid reasons on why people don't want to use resolved as their resolver, for example, when it comes to [routing traffic, including DNS requests via a VPN](https://github.com/NixOS/nixpkgs/pull/87016#issuecomment-631453065). In these cases, people should still be able to look up their local hostname and fqdn without having to bake it into `/etc/hosts`.
