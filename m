From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dnsmasq error: cannot open or create lease file
Date: Mon, 14 Dec 2015 19:10:40 +0000
Message-ID: <11718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11718
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty standard config:

```
  services.dnsmasq = {
    enable = true;
    servers = [ "8.8.8.8" "8.8.4.4" ];
    extraConfig = ''
      interface=wlp4s0,enp2s0,enp3s0
      bind-interfaces
      dhcp-range=192.168.1.10,192.168.1.254,24h
      dhcp-range=192.168.2.10,192.168.2.254,24h
      dhcp-range=192.168.3.10,192.168.3.254,24h
    '';
  };
```

```
Dec 14 19:51:04 apu systemd[1]: Starting Dnsmasq Daemon...
Dec 14 19:51:04 apu dnsmasq-pre-start[11323]: dnsmasq: syntax check OK.
Dec 14 19:51:04 apu dnsmasq[11329]: cannot open or create lease file /var/lib/misc/dnsmasq.leases: No such file or directory
Dec 14 19:51:04 apu dnsmasq[11329]: FAILED to start up
Dec 14 19:51:04 apu dnsmasq[11329]: dnsmasq: cannot open or create lease file /var/lib/misc/dnsmasq.leases: No such file or directory
Dec 14 19:51:04 apu systemd[1]: dnsmasq.service: Main process exited, code=exited, status=3/NOTIMPLEMENTED
Dec 14 19:51:04 apu systemd[1]: Failed to start Dnsmasq Daemon.
Dec 14 19:51:04 apu systemd[1]: dnsmasq.service: Unit entered failed state.
Dec 14 19:51:04 apu systemd[1]: dnsmasq.service: Failed with result 'exit-code'.

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11718
