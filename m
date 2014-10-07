From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: When closing the lid, the laptop does not suspend
Date: Tue, 07 Oct 2014 16:06:32 +0000
Message-ID: <4416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4416
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From someone on #gnome, "gnome 3.10 handles the lid itself, but 3.12 depends on logind to do so."

It looks like `displayManager.desktopManagerHandlesLidAndPower` needs to be disabled because it conflicts with how gnome 3.12 handles lid.

``` bash
$ systemd-inhibit 
     Who: /nix/store/i83rbnyxrby58pk9n1lq59w5yl2yrhzb-xsession gnome3 (UID 1000/cassou, PID 1902/systemd-inhibit)
    What: handle-power-key:handle-lid-switch
     Why: Unknown reason
    Mode: block
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4416
