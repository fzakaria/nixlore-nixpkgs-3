From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firewall: fix rpfilter blocking dhcp offers when no ip was bound yet
Date: Sun, 19 Nov 2017 21:36:57 +0000
Message-ID: <31839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31839
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When first bringing up an interface, the DHCP server's offer gets dropped by our firewall because of rpfilter.

Basically no packets will ever match for reverse-path as we don't have an IP address yet, hence nothing would route back through the interface. 

`dhcpcd` then after 10 seconds switches to auto-configuration (APIPA) giving the interface a `169.254.*.*` address. It then retries a dhcp request. Only now the OFFER does pass the rpfilter.

This change fixes the initial drops and allows us to gain a proper ip address almost instantly

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31839
base-commit: 944f35741cc6c38d1f9c1fcd71bbeec745d43f0c
