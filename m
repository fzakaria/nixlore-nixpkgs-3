From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-timesyncd timesync services crashes with failed assertion
Date: Fri, 23 Jan 2015 08:28:10 +0000
Message-ID: <5913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5913
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I set `services.timesyncd.enable = true` in my `configuration.nix` and switched, but the new timesync services crashes: 

```
# SYSTEMD_LOG_LEVEL=debug /run/current-system/sw/lib/systemd/systemd-timesyncd 
Added new server time1.google.com.
Added new server time2.google.com.
Added new server time3.google.com.
Added new server time4.google.com.
Removed server time1.google.com.
Removed server time2.google.com.
Removed server time3.google.com.
Removed server time4.google.com.
Assertion 'm' failed at src/libsystemd/sd-network/sd-network.c:301, function sd_network_monitor_unref(). Ignoring.
Failed to allocate manager: No such file or directory
```

According to the source code, this might be caused by the fact that `/run/systemd/netif/links/` doesn't exist. Does anyone know what that path is and why `systemd` seems surprised that it's not there?

I'm running NixOS 15.05pre56489.0e8187b (Dingo).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5913
