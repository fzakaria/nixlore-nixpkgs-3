From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox-guest nixos module: fix VBoxService systemd service
Date: Thu, 17 Sep 2015 09:47:30 +0000
Message-ID: <9876.c141025831@nixpkgs.nixlore.dev>
In-Reply-To: <9876@nixpkgs.nixlore.dev>
References: <9876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9876#issuecomment-141025831
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I had problems creating a VirtualBox with nixops, the error was `waiting for IP address` as in https://github.com/NixOS/nixops/issues/332. It seemed as `VirtualBox Guest Services` were not executed within the `http://nixos.org/releases/nixos/virtualbox-nixops-images/virtualbox-nixops-${name}.vdi.xz` image that is provided for the initial deployment, at least when executed on VirtualBox 5.0.4 with host extensions. Within the provided virtuabox-nixops image, `systemd-detect-virt` returned `kvm` instead of the `oracle` that would be required for the systemd `VirtualBox Guest Services` to run. As `VirtualBox Guest Services` is responsible for writing to `/VirtualBox/GuestInfo/Net/1/V4/IP`, nixops hangs with `waiting for IP address`.
With the change of the PR and a locally created `virtualbox-nixops.vid.xz` nixops worked as expected again.
