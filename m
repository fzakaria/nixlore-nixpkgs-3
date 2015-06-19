From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Explanation to desktopManagerHandlesLidAndPower
Date: Fri, 19 Jun 2015 09:22:58 +0000
Message-ID: <8401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8401
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this patch, systemd-inhibit outputs a descriptive message when
desktopManagerHandlesLidAndPower=true (the default).

Before the patch:

```
$ systemd-inhibit
     Who: /nix/store/[...]-xsession [...] (UID 1000/cassou, PID 18561/systemd-inhibit)
    What: handle-power-key:handle-lid-switch
     Why: Unknown reason
    Mode: block
```

After the patch:

```
$ systemd-inhibit
     Who: /nix/store/[...]-xsession [...] (UID 1000/cassou, PID 18561/systemd-inhibit)
    What: handle-power-key:handle-lid-switch
     Why: See NixOS configuration option 'services.xserver.displayManager.desktopManagerHandlesLidAndPower' for more information.
    Mode: block
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8401
base-commit: 6f4fbcc9817c8c69a8339a269c2aca9d5db22233
