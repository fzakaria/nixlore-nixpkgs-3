From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [WIP] Add canon lasor printer driver. (CAPT Printer Driver for Linux)
Date: Tue, 20 Aug 2019 06:34:01 +0000
Message-ID: <65069.c522875111@nixpkgs.nixlore.dev>
In-Reply-To: <65069@nixpkgs.nixlore.dev>
References: <65069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65069#issuecomment-522875111
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @layus,

Thanks for help.

I setup a dedicated netbook to test this, below are my steps

- clone https://github.com/layus/nixpkgs.git to /nixpkgs

```
[root@nixos:~]# git -C /nixpkgs/ rev-parse HEAD
13df34121652fb7c16076ec83046cdffbce0c229
```

- edit `configuration.nix`, rebuild and reboot

```
[root@nixos:~]# cat /etc/nixos/configuration.nix
{ config, pkgs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
      /nixpkgs/canon-cups-capt-config.nix
    ];

  nix = {
    binaryCaches = [
      "https://cache.nixos.org"
      "https://wizzup.cachix.org"
    ];

    binaryCachePublicKeys = [
      "wizzup.cachix.org-1:FDHBjAYzhSSGmX3ZGIhgl3+uwNFblIOzjPTb0edaVOw="
    ];
  };

  nixpkgs = {
    system = "x86_64-linux";
    config.allowUnfree = true;
  };

  boot.loader.grub.device = "/dev/sda";

  time.timeZone = "Asia/Bangkok";

  environment.systemPackages = with pkgs; [
    git vim wget
  ];

  services = {
    openssh.enable = true;
    printing.enable = true;
  };

  users.users.jane = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
  };

  system.stateVersion = "19.03";
}

[root@nixos:~]# nixos-rebuild switch
building Nix...
building the system configuration...
updating GRUB 2 menu...
activating the configuration...
setting up /etc...
reloading user units for jane...
setting up tmpfiles
```

- check for printer connection and ppd file

```
[root@nixos:~]# lpinfo -m | grep -i 3050
CNCUPSLBP3050CAPTK.ppd Canon LBP3010/LBP3018/LBP3050 CAPT (UK)

[root@nixos:~]# lpinfo -v
network beh
network https
network http
network ipps
network ipp
network lpd
network socket
direct usb://Canon/LBP3010/LBP3018/LBP3050?serial=0000B193CFSZ
```

- try to add the printer but failed (instruction from [here](https://wiki.gentoo.org/wiki/Canon_CAPT_Printer#Option_1:_Using_ccp:.2F.2Flocalhost:59687))

```
[root@nixos:~]# lpadmin -p LBP3050 -m CNCUPSLBP3050CAPTK.ppd -v ccp://localhost:59687 -E
lpadmin: Bad device-uri scheme "ccp".
```

`ccp://` protocol should handle by `ccpd` service, so I check the ccpd status but found no clue

```
[root@nixos:~]# systemctl status ccpd
● ccpd.service - Canon CAPT daemon
   Loaded: loaded (/nix/store/q43gygs4wj6ix3s108jmjwa2kjlhz796-canon-capt-driverpack/lib/systemd/system/ccpd.service; linked; vendor preset: enabled)
   Active: inactive (dead)

[root@nixos:~]# systemctl start ccpd

[root@nixos:~]# systemctl status ccpd
● ccpd.service - Canon CAPT daemon
   Loaded: loaded (/nix/store/q43gygs4wj6ix3s108jmjwa2kjlhz796-canon-capt-driverpack/lib/systemd/system/ccpd.service; linked; vendor preset: enabled)
   Active: active (running) since Tue 2019-08-20 13:28:40 +07; 29s ago
  Process: 833 ExecStart=/nix/store/q43gygs4wj6ix3s108jmjwa2kjlhz796-canon-capt-driverpack/bin/ccpd (code=exited, status=0/SUCCESS)
 Main PID: 843 (ccpd)
    Tasks: 1 (limit: 2337)
   Memory: 32.2M
   CGroup: /system.slice/ccpd.service
           └─843 /bin/ccpd /nix/store/b1hwbh1342m1719x8i2a7l98rfzdcxkk-cndrvcups-capt-2.71/bin/ccpd

Aug 20 13:28:38 nixos systemd[1]: Starting Canon CAPT daemon...
Aug 20 13:28:40 nixos systemd[1]: Started Canon CAPT daemon.

[root@nixos:~]# lpadmin -p LBP3050 -m CNCUPSLBP3050CAPTK.ppd -v ccp://localhost:59687 -E
lpadmin: Bad device-uri scheme "ccp".

```

Also status of cups

```
[root@nixos:~]# systemctl status cups
● cups.service - CUPS Scheduler
   Loaded: loaded (/nix/store/k71f88mpa9ydwkvl2rjkqagrrib6cfz2-cups-2.2.10/lib/systemd/system/cups.service; enabled; vendor preset: enabled)
  Drop-In: /nix/store/dz2zg2qf8fcdp6rnraj114785v3ksqll-system-units/cups.service.d
           └─overrides.conf
   Active: active (running) since Tue 2019-08-20 13:22:36 +07; 4min 30s ago
     Docs: man:cupsd(8)
  Process: 737 ExecStartPre=/nix/store/l4a36406qjizqkxlk8zsjdihm2024hb7-unit-script-cups-pre-start (code=exited, status=0/SUCCESS)
 Main PID: 759 (cupsd)
    Tasks: 1 (limit: 2337)
   Memory: 8.8M
   CGroup: /system.slice/cups.service
           └─759 /nix/store/k71f88mpa9ydwkvl2rjkqagrrib6cfz2-cups-2.2.10/sbin/cupsd -l

Aug 20 13:22:37 nixos cupsd[759]: Using policy "default" as the default.
Aug 20 13:22:37 nixos cupsd[759]: Full reload is required.
Aug 20 13:22:37 nixos cupsd[759]: Loaded MIME database from "/nix/store/sif9c34kgc419rs9chy0gxj88a9klv1h-cups-progs/share/cups/mime" and "/etc/cups": 78 types>
Aug 20 13:22:37 nixos cupsd[759]: Loading job cache file "/var/cache/cups/job.cache"...
Aug 20 13:22:37 nixos cupsd[759]: Full reload complete.
Aug 20 13:22:37 nixos cupsd[759]: Cleaning out old files in "/var/cache/cups".
Aug 20 13:22:37 nixos cupsd[759]: Listening to [v1.::1]:631 on fd 6...
Aug 20 13:22:37 nixos cupsd[759]: Listening to 127.0.0.1:631 on fd 7...
Aug 20 13:22:37 nixos cupsd[759]: Listening to /var/run/cups/cups.sock on fd 8...
Aug 20 13:22:37 nixos cupsd[759]: Resuming new connection processing...
```

I wipe the Arch linux installation on this test netbook during NixOS installation procress (silly me) and I can't compare any command outputs.

beside `ccp://` protocol problem there also missing `ccpdadmin` command
