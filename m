From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Setting firewall.enable to false does not activate properly on nixos-rebuild switch
Date: Tue, 13 Oct 2015 06:17:34 +0000
Message-ID: <10368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10368
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hurks. I keep running into nitty things with switch-based activation. :(

See above: when the firewall was enabled and I set it to "false" then after that I loose access to the iptables binary, so it seems the change was applied in general. However, installing the binaries into my environment manually and taking a look at the kernel itself shows that it keeps the old rules.

Is this really intentional? This wouldn't apply cleanly for a reboot and the machine will be in an unpredictable state. Or is this just "don't manage the firewall any longer"?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10368
