From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd.network.dhcpNetworks: init nixos option
Date: Mon, 28 Oct 2019 17:42:41 +0000
Message-ID: <72044.c547064892@nixpkgs.nixlore.dev>
In-Reply-To: <72044@nixpkgs.nixlore.dev>
References: <72044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72044#issuecomment-547064892
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure though if such an option is a good idea.

me neither, especially the interface ..

It mainly solves my need short-term need and I wanted to register a requirement for pluggable network hardware (mainly desktops, laptops)

> Also it is already sort of implemented by the fact that `nixos-generate-config` enables `DHCP` for each interface detected during install.

It doesn't work for usb modems and other runtime-pluggable hardware, especially since their interface names can change on re-plug.

I agree that it might be better to predicate on driver name, as you suggested on the previous PR.
