From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xserver.nix: Drop -logverbose
Date: Tue, 30 Sep 2014 14:37:37 +0000
Message-ID: <4333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4333
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`display-manager.unit` spams my journal regularly with many

```
display-manager-start[1846]: GetModeLine - scrn: 0 clock: 75200
display-manager-start[1846]: GetModeLine - hdsp: 1366 hbeg: 1414 hend: 1478 httl: 1582
display-manager-start[1846]: vdsp: 768 vbeg: 772 vend: 779 vttl: 792 flags: 9
```

Those seems to be caused by `-logverbose` on `xserverArgs` in `xserver.nix:486`. 

Is this flag really necessary? It makes reading logs pretty hard, and my `/var/log/X.0.log` has grown to more than 140Mb in the course of two-or-so days.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4333
