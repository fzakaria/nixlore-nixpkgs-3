From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd service: order before network target
Date: Mon, 06 Aug 2018 09:55:46 +0000
Message-ID: <44524.c410654164@nixpkgs.nixlore.dev>
In-Reply-To: <44524@nixpkgs.nixlore.dev>
References: <44524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44524#issuecomment-410654164
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The semantics of the `network.target` is that all physical interface are [available](https://www.freedesktop.org/wiki/Software/systemd/NetworkTarget/). We should not change that. There is a dedicated target called `network-online.target` that can be used for that (Also services would be more reliable if they would retry on failure instead of hoping that systemd can magically fix all network problems) Both systemd-networkd and network-manager are using it. Maybe dhcpcd's hook mechanism can be used to start/stop this target based on leases.
