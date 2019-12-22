From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] btpd: init at 0.16, add module
Date: Sun, 22 Dec 2019 18:13:36 +0000
Message-ID: <56279.c568289617@nixpkgs.nixlore.dev>
In-Reply-To: <56279@nixpkgs.nixlore.dev>
References: <56279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56279#issuecomment-568289617
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not entirely sure how one is supposed to use this. I set `services.btpd.enable = true;`, add myself to the "btpd" group.
```
# btcli -d /var/lib/btpd stat
cannot open connection to btpd in /var/lib/btpd (Permission denied).
# ls /var/lib/btpd -la
total 16
drwxr-xr-x  3 btpd btpd 4096 Dec 22 12:57 .
drwxr-xr-x 15 root root 4096 Dec 22 12:57 ..
-rw-r--r--  1 btpd btpd    5 Dec 22 12:57 pid
srw-------  1 btpd btpd    0 Dec 22 12:57 sock
drwxr-xr-x  2 btpd btpd 4096 Dec 22 12:57 torrents
```
After forcing the permissions and adding a torrent I got it to crash:
```
# journalctl -u btpd
-- Logs begin at Thu 2018-12-27 15:27:48 EST, end at Sun 2019-12-22 13:11:23 EST. --
Dec 22 12:57:36 nixos systemd[1]: Started BitTorrent Protocol Daemon.
Dec 22 13:10:42 nixos btpd[10772]: Dec 22 13:10:42 btpd: Starting torrent 'debian-10.2.0-i386-netinst.iso'.
Dec 22 13:10:42 nixos btpd[10772]: Dec 22 13:10:42 error: failed to stat '/home/user/debian-10.2.0-i386-netinst.iso' (Permission denied).
Dec 22 13:10:42 nixos btpd[10772]: Dec 22 13:10:42 btpd: Stopped torrent 'debian-10.2.0-i386-netinst.iso'.
Dec 22 13:10:42 nixos systemd[1]: btpd.service: Main process exited, code=dumped, status=11/SEGV
Dec 22 13:10:42 nixos systemd[1]: btpd.service: Failed with result 'core-dump'.
```
