From: "Vskilet" <Vskilet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fprintd-enroll can't use fprintd.conf
Date: Thu, 08 Nov 2018 18:42:34 +0000
Message-ID: <49872.c437110537@nixpkgs.nixlore.dev>
In-Reply-To: <49872@nixpkgs.nixlore.dev>
References: <49872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49872#issuecomment-437110537
X-GitHub-Login: Vskilet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ho ! @zimbatm you're right !
```
--> systemctl status fprintd.service        
● fprintd.service - Fingerprint Authentication Daemon
   Loaded: loaded (/nix/store/a6p2nf7d891iip6qbya8im4zhdqi9sp4-unit-fprintd.service/fprintd.service; linked; vendor preset: enabled)
   Active: inactive (dead)

nov. 08 17:53:13 systemd[1]: Starting Fingerprint Authentication Daemon...
nov. 08 17:53:13 systemd[1]: Started Fingerprint Authentication Daemon.
nov. 08 17:53:13 fprintd[1773]: Could not open fprintd.conf: No such file or directory
nov. 08 18:33:27 systemd[1]: Starting Fingerprint Authentication Daemon...
nov. 08 18:33:27 systemd[1]: Started Fingerprint Authentication Daemon.
nov. 08 18:33:27 fprintd[3935]: Could not open fprintd.conf: No such file or directory
nov. 08 19:35:52 systemd[1]: Starting Fingerprint Authentication Daemon...
nov. 08 19:35:52 systemd[1]: Started Fingerprint Authentication Daemon.
nov. 08 19:35:52 fprintd[5943]: Could not open fprintd.conf: No such file or directory
```

But I try to start it and enroll fingerprint but it the same : 
```
found 1 devices
Device at /net/reactivated/Fprint/Device/0
Using device /net/reactivated/Fprint/Device/0
User vskilet has no fingers enrolled for Validity VFS5011.
```
