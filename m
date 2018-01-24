From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: question: keepalived not listening on any interface
Date: Wed, 24 Jan 2018 17:25:56 +0000
Message-ID: <34237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34237
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I am trying to get `keepalived` to show via netstat that it's actually listening on UDP. Keepalived is running in a libvirtd VM and I have in `ip a` output:
```
inet 10.1.1.20/32 scope global enp0s2
valid_lft forever preferred_lft forever
```
I can ping 10.1.1.20 from this VM.

I also have 
`boot.kernel.sysctl = {"net.ipv4.ip_forward" = 1;};` as part of the VM configuration (I don't have this on the host machine)

I also have TCP health checks in place, which all work (although the point is to move UDP packets through keepalived).

Currently, sending anything to 10.1.1.20 (the floating ip), besides ping, just seems to end up in a black hole.

@wkennington I saw that you wrote a some keepalived modules outside of NixOS, perhaps you have an idea of what might be wrong?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34237
