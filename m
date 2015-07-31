From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firewall blocks internal libvirtd packets
Date: Fri, 31 Jul 2015 14:33:06 +0000
Message-ID: <9067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9067
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libvirtd creates a default virtual switch (called `virbr0`) with a running DHCP server for all guest VMs. Our firewall seems to block all (or DHCP specific?) packets to guest VMs because when I disable the firwall it works.

I've already put all libvirt related interfaces to `networking.firewall.trustedInterfaces` and allowed DHCP specific ports for TCP/UDP but the problem isn't solved.

Any ideas?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9067
