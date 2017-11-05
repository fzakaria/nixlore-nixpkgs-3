From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard - waiting for DNS before trying to start the interface
Date: Sun, 05 Nov 2017 12:10:37 +0000
Message-ID: <30459.c341968489@nixpkgs.nixlore.dev>
In-Reply-To: <30459@nixpkgs.nixlore.dev>
References: <30459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30459#issuecomment-341968489
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I disabled IPv6 on my notebook and still the same:
```
    networking = {
        # Disable IPv6
        enableIPv6 = false;
```


```
-- Reboot --
Nov 05 13:04:50 subi systemd[1]: Starting WireGuard Tunnel - wg_home...
Nov 05 13:04:50 subi ip[5174]: Cannot find device "wg_home"
Nov 05 13:04:50 subi wg[5575]: Name or service not known: `servi.home.sjau.ch:51820'
Nov 05 13:04:50 subi systemd[1]: wireguard-wg_home.service: Main process exited, code=exited, status=1/FAILURE
Nov 05 13:04:50 subi systemd[1]: Failed to start WireGuard Tunnel - wg_home.
Nov 05 13:04:50 subi systemd[1]: wireguard-wg_home.service: Unit entered failed state.
Nov 05 13:04:50 subi systemd[1]: wireguard-wg_home.service: Failed with result 'exit-code'.
```
