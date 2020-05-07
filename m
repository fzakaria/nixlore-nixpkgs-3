From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No DNS until restarting firefox
Date: Thu, 07 May 2020 21:52:08 +0000
Message-ID: <87221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87221
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

This is a weird problem. Upon logging in, intermittently Firefox (which starts up automatically depending on if it was open when I last rebooted), refuses to connect to any webpages until I restart the browser entirely (opening a new tab does not help).

**To Reproduce**

Pertinent component of my configuration.nix. I've tried various permutations of these settings.

```
  # Enable networking
  networking.interfaces.enp0s31f6.useDHCP = true;
  # networking.interfaces.wlp2s0.useDHCP = true;
  networking.networkmanager.enable = true;
  networking.resolvconf.dnsExtensionMechanism = false;
```

1. Restart with Firefox open
2. Attempt to navigate to any webpage
3. curl ifconfig.co (confirm internet is working)
3. Restart Firefox (internet works)

**Expected behavior**
Firefox connects immediately to internet, or connects to the internet once the network has fully initialized.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87221
