From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Thinkpad E495 does not shutdown
Date: Mon, 23 Sep 2019 11:53:29 +0000
Message-ID: <69289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69289
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The Thinkpad E495 does not shutdown properly after a normal Nixos installation. The OS
shuts down but a lit screen and a working keyoard is still there.

**To Reproduce**
Just follow a normal NixOS install guide on a Thinkpad E495

**Metadata**
system: "x86_64-linux"
channels: "nixos-19.03"
Kernel: 4.2
CPU: AMD Ryzen 7 3700U

**Solution**
A Kernel newer then 5.x has to be used and redistributable firmware has to be enabled.
```
hardware.enableRedistributableFirmware = true;
boot.kernelPackages = pkgs.linuxPackages_5_2;
```

@Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69289
