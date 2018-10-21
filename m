From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd service: order before network target
Date: Sun, 21 Oct 2018 12:19:20 +0000
Message-ID: <44524.c431664220@nixpkgs.nixlore.dev>
In-Reply-To: <44524@nixpkgs.nixlore.dev>
References: <44524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44524#issuecomment-431664220
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This problem sounds similar to `systemd-udev-settle.service`. If we would allow something like http://linux-ip.net/html/adv-nonlocal-bind.html then we would not need network connectivity at all for services that try to bind ips. And cloud-init should just restarted more often instead.
