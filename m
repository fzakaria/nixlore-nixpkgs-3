From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cups does not detect my wireless printer
Date: Wed, 11 Mar 2015 22:39:59 +0000
Message-ID: <5409.c78388419@nixpkgs.nixlore.dev>
In-Reply-To: <5409@nixpkgs.nixlore.dev>
References: <5409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5409#issuecomment-78388419
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like `cups-browsed.service` depends on `cups.service`:

```
    systemd.services.cups-browsed =
      { description = "Make remote CUPS printers available locally";

        wantedBy = [ "multi-user.target" ];
        wants = [ "cups.service" "avahi-daemon.service" ];
        after = [ "cups.service" "avahi-daemon.service" ];
```

output of `systemctl start cups-browsed.service`:

```
systemd[1]: Cannot add dependency job for unit cups.service, ignoring: Unit cups.service failed to load: No such file or directory.
systemd[1]: Starting Make remote CUPS printers available locally...
systemd[1]: Started Make remote CUPS printers available locally.
cups-browsed[2759]: Remote support for DNSSD not supported
```

`avahi-browse` wasn't available on my system. I had to enable it with `services.avahii.enable = tru
e;`. Here is the output:

```
$ avahi-browse _ipp._tcp -r
+ enp0s25 IPv4 HP LaserJet CP1525N (9DA24D)                  _ipp._tcp            local
= enp0s25 IPv4 HP LaserJet CP1525N (9DA24D)                  _ipp._tcp            local
   hostname = [NPI9DA24D.local]
   address = [192.168.1.13]
   port = [631]
   txt = ["Scan=F" "Duplex=F" "Color=T" "note=" "adminurl=http://NPI9DA24D.local." "priority=10" "product=(HP LaserJet CP1525N)" "ty=HP LaserJet CP1525N" "URF=CP99,W8,OB10,PQ3-4-5,ADOBERGB24,DEVRGB24,DEVW8,SRGB24,IS1-2-4,MT1-2-3-5-12,MT1-2-3-5-12,RS600" "rp=ipp/printer" "pdl=application/postscript,application/vnd.hp-PCL,application/vnd.hp-PCLXL,application/pdf,image/urf" "qtotal=1" "txtvers=1"]
```

CUPS doesn't show this printer in the web interface (`http://localhost:631`). Any idea @kirelagin ?
