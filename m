From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fail2ban service is broken (systemd backend fails)
Date: Sat, 26 Dec 2015 18:50:07 +0000
Message-ID: <11964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11964
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fail2ban seems to be entirely non-functional, with the new systemd version. The error is

```
Dec 26 10:46:37 duncan fail2ban.jail[1058]: ERROR Backend 'systemd' failed to initialize due to No module named systemd
Dec 26 10:46:37 duncan fail2ban.jail[1058]: ERROR Failed to initialize any backend for Jail 'ssh-iptables'
```

I just upgraded to the latest nixos-unstable, and my fail2ban configuration reads

```
    fail2ban = {
      enable = true;
      jails.ssh-iptables = "enabled = true";
    };
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11964
