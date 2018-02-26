From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: network-online.target is reached before network is online
Date: Mon, 26 Feb 2018 04:26:22 +0000
Message-ID: <35567.c368386865@nixpkgs.nixlore.dev>
In-Reply-To: <35567@nixpkgs.nixlore.dev>
References: <35567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35567#issuecomment-368386865
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the default behaviour of `dhcpcd -w`. It will wait for any address to be configured. Back when I added support for `network-online.target` I thought that this was the best solution because the host could either have IPv4 or IPv6 connectivity. If there are multiple NICs it will also wait for only one address to be configured.

`dhcpcd` also has the `--waitip [4|6]` option to wait for either a IPv4 or IPv6 address. As we don't know which protocol is expected from the current options in the module system it may wait indefinitely or fail due to a systemd timeout. This will also not work for multiple interfaces.

`networkd` on the other hand will wait for all interfaces it manages to be configured before activating `network-online.target`. It is also possible to configure interfaces to be ignored for `network-online.target`. (`RequiredForOnline=`)
