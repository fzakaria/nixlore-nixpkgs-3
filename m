From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No Boot Logs
Date: Tue, 16 May 2017 05:59:06 +0000
Message-ID: <25820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25820
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

For whatever reason I don't seem to have any boot logs. The earliest log that I have in journalctl are related to starting syncthing. 

I also noticed that in dmesg the following shows up: 

```
[    3.564464] systemd-journald[2269]: Received request to flush runtime journal from PID 1 
```

I don't know if maybe that is related to the problem? 

Here is the start of my logs after booting, unless I'm mistaken there should be starting a lot earlier.: 

```
-- Reboot --
May 15 22:03:30 atom syncthing-inotify[2840]: [WARNING] Cannot connect to Syncthing: Get http://127.0.0.1:8
May 15 22:03:30 atom syncthing[2839]: [CYABX] 22:03:30 INFO: syncthing v0.14.23 "Dysprosium Dragonfly" (go1
May 15 22:03:30 atom syncthing[2839]: [CYABX] 22:03:30 INFO: My ID: CYABX2H-IJ5IQJS-Z7GDTIW-HFQNKLD-66FEX52
May 15 22:03:30 atom syncthing-inotify[2840]: [WARNING] Cannot connect to Syncthing: Get http://127.0.0.1:8
May 15 22:03:30 atom syncthing[2839]: [CYABX] 22:03:30 INFO: Single thread SHA256 performance is 461 MB/s u
May 15 22:03:31 atom syncthing[2839]: [CYABX] 22:03:31 INFO: Hashing performance with weak hash is 387.66 M
May 15 22:03:31 atom syncthing-inotify[2840]: [WARNING] Cannot connect to Syncthing: Get http://127.0.0.1:8
May 15 22:03:31 atom syncthing[2839]: [CYABX] 22:03:31 INFO: Hashing performance without weak hash is 448.3
May 15 22:03:31 atom syncthing[2839]: [CYABX] 22:03:31 INFO: Weak hash enabled, as it has an acceptable per
May 15 22:03:31 atom systemd[2891]: Reached target Paths.
May 15 22:03:31 atom systemd[2891]: Reached target Timers.
May 15 22:03:31 atom systemd[2891]: Reached target Sockets.
May 15 22:03:31 atom systemd[2891]: Reached target Basic System.
May 15 22:03:31 atom systemd[2891]: Starting SSH Agent...
May 15 22:03:31 atom systemd[2891]: Started SSH Agent.
May 15 22:03:31 atom systemd[2891]: Reached target Default.
May 15 22:03:31 atom systemd[2891]: Startup finished in 18ms
```

## Technical details

I'm running ZOL with /var/log/journal in a separate data set with posixacls turned on.

* System: (NixOS: 17.03.1091.dc7dc77cde (Gorilla))
* Nix version: (nix-env (Nix) 1.11.8)
* Nixpkgs version: ("17.03.1091.dc7dc77cde")
* Sandboxing enabled: (build-use-sandbox = true)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25820
