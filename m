From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The bluedevil shows no adapters when using KDE5 on 15.09 branch
Date: Wed, 24 Feb 2016 10:15:37 +0000
Message-ID: <13417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13417
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bluetooth is definitely working as:

```
>  hcitool dev                                                                                                                    ~
Devices:
        hci0    34:02:86:68:D5:1B
> rfkill list                                                                                                                    ~
0: hci0: Bluetooth
        Soft blocked: no
        Hard blocked: no
```

Also I was able to scan my phone from the console.

However inside KDE5's bluedevil GUI app, there's no bluetooth adapters shown. This I guess might have something to do with bluez4 vs bluez5 (as bluez4 is still the default for both KDE4 and KDE5 on 15.09, but on master, bluez5 is now used if you don't use KDE4). I wasn't able to test whether bluez5 would make it work, because the 15.09 branch bluez5 has a bad upstream URL.

i.e. this doesn't work on 15.09:

```
        nixpkgs.config = {
            packageOverrides = pkgs: {
                bluez = pkgs.bluez5; # bluez by default is still bluez4, here we use bluez5 for kde5
            };
        };
```

Rebuilds was stuck trying to install:

```
trying http://www.freedesktop.org/software/media-player-info/media-player-info-22.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  0:01:44 --:--:--     0
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13417
