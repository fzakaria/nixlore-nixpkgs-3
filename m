From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.networking: Port tests to python
Date: Mon, 16 Dec 2019 09:21:27 +0000
Message-ID: <75721.c565975091@nixpkgs.nixlore.dev>
In-Reply-To: <75721@nixpkgs.nixlore.dev>
References: <75721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75721#issuecomment-565975091
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> machine# [    5.747061] systemd-networkd[525]: /etc/systemd/network/40-tap0.network:27: Invalid Gateway='', ignoring assignment: Invalid argument
machine# [    5.754528] systemd-networkd[525]: /etc/systemd/network/40-tun0.network:27: Invalid Gateway='', ignoring assignment: Invalid argument

This is "just" a warning which happens if `useDHCP = true`, but no Gateway is set for `networking.interfaces.<interface>`. Should be fixed in #75193 though.
