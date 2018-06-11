From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: fix autostart service
Date: Mon, 11 Jun 2018 18:10:57 +0000
Message-ID: <41841.c396334938@nixpkgs.nixlore.dev>
In-Reply-To: <41841@nixpkgs.nixlore.dev>
References: <41841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41841#issuecomment-396334938
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

default generated config samba-smbd.service -  

```
[Unit]
Description=Samba Service Daemon smbd
PartOf=samba.target
X-Restart-Triggers=/nix/store/hfjp39xq19b3h4h8y9vrxjabp0q15rnz-smb.conf

[Service]
Environment="LD_LIBRARY_PATH=/nix/store/c5wlvh9g9xxh4wca6l1klj1clxifz9qh-systemd-238/lib"
Environment="LOCALE_ARCHIVE=/run/current-system/sw/lib/locale/locale-archive"
Environment="PATH=/nix/store/jy9knxp7nmw80jkf932axrs1b4p9k4hi-coreutils-8.29/bin:/nix/store/n7km6qpl46bd9lkvf9cvzwv6gks7szls-findutils-4.6.0/bin:/nix/store/z2g1kvn7rflq65y5j2ayd7xp7gvbhdi2-gnugrep-3.1/bin:/nix/store/p844gl2lb267aii2jdv5bqx4ph68l25m-gnused-4.4/bin:/nix/store/c5wlvh9g9xxh4wca6l1klj1clxifz9qh-systemd-238/bin:/nix/store/jy9knxp7nmw80jkf932axrs1b4p9k4hi-coreutils-8.29/sbin:/nix/store/n7km6qpl46bd9lkvf9cvzwv6gks7szls-findutils-4.6.0/sbin:/nix/store/z2g1kvn7rflq65y5j2ayd7xp7gvbhdi2-gnugrep-3.1/sbin:/nix/store/p844gl2lb267aii2jdv5bqx4ph68l25m-gnused-4.4/sbin:/nix/store/c5wlvh9g9xxh4wca6l1klj1clxifz9qh-systemd-238/sbin"
Environment="TZDIR=/nix/store/1baqg9dabp6jcr1p589mv2xgbgrknly8-tzdata-2018e/share/zoneinfo"



ExecReload=/nix/store/jy9knxp7nmw80jkf932axrs1b4p9k4hi-coreutils-8.29/bin/kill -HUP $MAINPID
ExecStart=/nix/store/l6z2i63dhckjig3snvf11bq2f040a7a0-samba-4.7.6/sbin/smbd --foreground --no-process-group
LimitNOFILE=16384
NotifyAccess=all
PIDFile=/run/smbd.pid
Type=notify

```
Service not start after network.target

```
 samba-smbd.service - Samba Service Daemon smbd
   Loaded: loaded (/nix/store/hrzfnd1yi0nhfainyipdaha70xjjld63-unit-samba-smbd.service/samba-smbd.service; enabled; vendor preset: enabled)
   Active: failed (Result: signal) since Mon 2018-06-11 16:41:55 MSK; 4h 29min ago
  Process: 1520 ExecStart=/nix/store/9gyvdc0l9k976m9f9b70sr86658b7897-samba-4.7.6/sbin/smbd --foreground --no-process-group (code=killed, signal=ABRT)
 Main PID: 1520 (code=killed, signal=ABRT)
   Status: "smbd: ready to serve connections..."

июн 11 16:41:52 NixOS-VMWare systemd[1]: Starting Samba Service Daemon smbd...
июн 11 16:41:55 NixOS-VMWare systemd[1]: Started Samba Service Daemon smbd.
июн 11 16:41:55 NixOS-VMWare systemd[1]: ^[[0;1;39m^[[0;1;39msamba-smbd.service: Main process exited, code=killed, status=6/ABRT
июн 11 16:41:55 NixOS-VMWare systemd[1]: ^[[0;1;39m^[[0;1;39msamba-smbd.service: Failed with result 'signal'.

```
