From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tinc -netdev systemd service can fail with ioctl(TUNSETIFF): Device or resource busy
Date: Wed, 31 Oct 2018 13:51:30 +0000
Message-ID: <27070.c434694545@nixpkgs.nixlore.dev>
In-Reply-To: <27070@nixpkgs.nixlore.dev>
References: <27070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27070#issuecomment-434694545
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Upon a reboot of 18.09 machines tinc no longer links at startup here, so this is breakage entering 18.09 :/ unless it's the bump to 1.1pre17, but the failure mode makes me think it's a bug in the updated nixos module.

I'm getting `tincd[1456]: Can't write to Linux tun/tap device (tun mode) /dev/net/tun: Input/output error` and the route to the interface not being set.

Currently investigating further.
