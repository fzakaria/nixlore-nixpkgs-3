From: "wlhlm" <wlhlm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenVPN not working inside container
Date: Tue, 20 Sep 2016 09:46:16 +0000
Message-ID: <18708.c248254608@nixpkgs.nixlore.dev>
In-Reply-To: <18708@nixpkgs.nixlore.dev>
References: <18708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18708#issuecomment-248254608
X-GitHub-Login: wlhlm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally found the problem. @Mic92 was right with the `Device*` options.

By default, `nixos-container` creates a service file for every container (`container@<name>.service`) and [sets `DevicePolicy=closed`](https://github.com/NixOS/nixpkgs/blob/3aef93e8f046210f1715b555d835f2f20cd07753/nixos/modules/virtualisation/containers.nix#L520), meaning the container can't access any devices that aren't explicitly allowed with `DeviceAllow` (except for `/dev/null`, `/dev/zero`, `/dev/full`, `/dev/random`, and `/dev/urandom`).

Editing the containers module to set `DeviceAllow=/dev/net/tun rw` (or `DevicePolicy=auto`) fixes the issue and OpenVPN  can create a tun interface without problems.

I'll submit PRs for `nixos-container` and containers module shortly.  I'll also look into adding capabilities options to the containers module, as this currently only works with `privateNetwork = true`.
