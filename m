From: "MordragT" <MordragT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dnsmasq fails to restart during nixos-rebuild switch
Date: Thu, 14 Apr 2022 12:29:08 +0000
Message-ID: <20863.c1099134192@nixpkgs.nixlore.dev>
In-Reply-To: <20863@nixpkgs.nixlore.dev>
References: <20863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20863#issuecomment-1099134192
X-GitHub-Login: MordragT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure if this is related but every time I try to switch my configuration it get the following warning/error.

```
warning: the following units failed: systemd-networkd-wait-online.service

× systemd-networkd-wait-online.service - Wait for Network to be Configured
     Loaded: loaded (/etc/systemd/system/systemd-networkd-wait-online.service; enabled; vendor preset: disabled)
    Drop-In: /nix/store/qbp6s2w0hr6vpgd542swzc28ilh8sd3n-system-units/systemd-networkd-wait-online.service.d
             └─overrides.conf
     Active: failed (Result: exit-code) since Thu 2022-04-14 14:25:07 CEST; 27ms ago
       Docs: man:systemd-networkd-wait-online.service(8)
    Process: 8511 ExecStart=/nix/store/4sjmk6209x5c6ns3b7193qpq03r7m8wv-systemd-250.4/lib/systemd/systemd-networkd-wait-online --timeout=120 (code=exited, status=1/FAILURE)
   Main PID: 8511 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 4ms

Apr 14 14:23:07 tom-pc systemd[1]: Starting Wait for Network to be Configured...
Apr 14 14:25:07 tom-pc systemd-networkd-wait-online[8511]: Timeout occurred while waiting for network connectivity.
Apr 14 14:25:07 tom-pc systemd[1]: systemd-networkd-wait-online.service: Main process exited, code=exited, status=1/FAILURE
Apr 14 14:25:07 tom-pc systemd[1]: systemd-networkd-wait-online.service: Failed with result 'exit-code'.
Apr 14 14:25:07 tom-pc systemd[1]: Failed to start Wait for Network to be Configured.
warning: error(s) occurred while switching to the new configuratio
```

Edit: I am also using systemd-networkd and I am on nixos-unstable fully updated.
