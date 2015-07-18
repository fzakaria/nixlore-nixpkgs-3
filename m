From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dnsmasq should have dependency on networking.extraHosts for restarting purposes
Date: Sat, 18 Jul 2015 10:46:25 +0000
Message-ID: <8874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8874
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed an entry from networking.extraHosts and ran `nixos-rebuild switch`. However the old value was still cached by dnsmasq, so I had to manually restart that service. NixOS should ideally be smart enough to realize itself that changing /etc/hosts and rebuilding implies restarting dnsmasq

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8874
