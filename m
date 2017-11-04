From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard - waiting for DNS before trying to start the interface
Date: Sat, 04 Nov 2017 17:50:40 +0000
Message-ID: <30459.c341916466@nixpkgs.nixlore.dev>
In-Reply-To: <30459@nixpkgs.nixlore.dev>
References: <30459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30459#issuecomment-341916466
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually, this hasn't been solved yet...

it's still failing

```
-- Reboot --
Nov 04 18:45:18 subi systemd[1]: Starting WireGuard Tunnel - wg_home...
Nov 04 18:45:18 subi ip[5601]: Cannot find device "wg_home"
Nov 04 18:45:18 subi systemd[1]: wireguard-wg_home.service: Main process exited, code=exited, status=1/FAILURE
Nov 04 18:45:18 subi wg[6019]: Name or service not known: `servi.home.sjau.ch:51820'
Nov 04 18:45:18 subi systemd[1]: Failed to start WireGuard Tunnel - wg_home.
Nov 04 18:45:18 subi systemd[1]: wireguard-wg_home.service: Unit entered failed state.
Nov 04 18:45:18 subi systemd[1]: wireguard-wg_home.service: Failed with result 'exit-code'.
```

Wouldn't it be better for wg to retry automatically?
