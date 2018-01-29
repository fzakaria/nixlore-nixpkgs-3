From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xautolock service failed to execute locker
Date: Mon, 29 Jan 2018 04:46:30 +0000
Message-ID: <34371.c361139341@nixpkgs.nixlore.dev>
In-Reply-To: <34371@nixpkgs.nixlore.dev>
References: <34371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34371#issuecomment-361139341
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of `configuration.nix`:
```
  environment.systemPackages = (import ./common-packages.nix pkgs) ++
  ( with pkgs; [
    chromium
    i3lock
  ]); 
    services.xserverxautolock = {
      enable = true;
      time = 1;
      locker = "i3lock";
    };
```


```
$ systemctl --user status xautolock.service 
● xautolock.service - xautolock service
   Loaded: loaded (/nix/store/nqkcdhh4nzcl8b236ia99fvp5x7cq3z6-unit-xautolock.service/xautolock.service; static; vendor preset: enabled)
   Active: active (running) since Mon 2018-01-29 12:37:47 CST; 5min ago
 Main PID: 31034 (xautolock)
   CGroup: /user.slice/user-1000.slice/user@1000.service/xautolock.service
           └─31034 /nix/store/f47jmnz6hmwh6q979vhgbczj5sf2nfi4-xautolock-2.2/bin/xautolock -noclose -time 1 -locker i3lock

Jan 29 12:37:47 Altocumulus systemd[30966]: Started xautolock service.
Jan 29 12:39:08 Altocumulus xautolock[31034]: /bin/sh: line 0: exec: i3lock: not found
Jan 29 12:40:09 Altocumulus xautolock[31034]: /bin/sh: line 0: exec: i3lock: not found
Jan 29 12:41:10 Altocumulus xautolock[31034]: /bin/sh: line 0: exec: i3lock: not found
Jan 29 12:42:11 Altocumulus xautolock[31034]: /bin/sh: line 0: exec: i3lock: not found
```
