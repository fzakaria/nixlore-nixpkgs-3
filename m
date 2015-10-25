From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Default kernel hard-locks on unstable
Date: Sun, 25 Oct 2015 15:57:43 +0000
Message-ID: <10607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10607
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least three people have reported hard-locks with the default kernel on unstable.

Symptoms are:
- System hard-locks (no response to local or remote input) after a few hours, regardless of load
- System may spontaneously power-off under heavy load
- System experiences data loss up to several hours prior to the lockup
- System may be a physical machine or a KVM client

The problem does not occur on systems using kernel 4.2, so the suggested workaround is to put

```
boot.kernelPackages = pkgs.linuxPackages_4_2;
```

in `/etc/nixos/configuration.nix`. We should upgrade the default kernel on unstable as soon as possible.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10607
