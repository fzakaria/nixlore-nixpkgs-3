From: "dalaing" <dalaing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The piwik module has permission errors related to the unix socket it uses.
Date: Sun, 30 Jul 2017 23:06:28 +0000
Message-ID: <27704.c318936432@nixpkgs.nixlore.dev>
In-Reply-To: <27704@nixpkgs.nixlore.dev>
References: <27704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27704#issuecomment-318936432
X-GitHub-Login: dalaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The socket exists:
```
$ ls -las /run/phpfpm-piwik.sock 
0 srw------- 1 piwik root 0 Jul 30 22:51 /run/phpfpm-piwik.sock
```

The `phpfpm-piwik` service is running:
```
$ systemctl status phpfpm-piwik.service
● phpfpm-piwik.service - PHP FastCGI Process Manager service for pool piwik
   Loaded: loaded (/nix/store/a3j3qq1smwbdkzw3b1n20ffz0w9hicl0-unit-phpfpm-piwik.service/phpfpm-piwik.service; enabled; vendor preset: enabled)
   Active: active (running) since Sun 2017-07-30 22:51:14 UTC; 4min 33s ago
  Process: 1738 ExecStartPre=/nix/store/dnx8gaimmwlxfabisji90zfpsl63zaqr-unit-script/bin/phpfpm-piwik-pre-start (code=exited, status=0/SUCCESS)
 Main PID: 1743 (php-fpm)
   Status: "Processes active: 0, idle: 10, Requests: 0, slow: 0, Traffic: 0req/sec"
    Tasks: 11 (limit: 4915)
   CGroup: /phpfpm.slice/phpfpm-piwik.service
           ├─1743 php-fpm: master process (/nix/store/agy2mp7gvrzaknbbfy75vcn39vhdxx1i-phpfpm-piwik.conf)
           ├─1746 php-fpm: pool piwik
           ├─1747 php-fpm: pool piwik
           ├─1748 php-fpm: pool piwik
           ├─1749 php-fpm: pool piwik
           ├─1750 php-fpm: pool piwik
           ├─1751 php-fpm: pool piwik
           ├─1752 php-fpm: pool piwik
           ├─1753 php-fpm: pool piwik
           ├─1754 php-fpm: pool piwik
           └─1755 php-fpm: pool piwik

Jul 30 22:51:14 piwik systemd[1]: Starting PHP FastCGI Process Manager service for pool piwik...
Jul 30 22:51:14 piwik php-fpm[1743]: [NOTICE] fpm is running, pid 1743
Jul 30 22:51:14 piwik php-fpm[1743]: [NOTICE] ready to handle connections
Jul 30 22:51:14 piwik systemd[1]: Started PHP FastCGI Process Manager service for pool piwik.
Jul 30 22:51:14 piwik php-fpm[1743]: [NOTICE] systemd monitor interval set to 10000ms
```

The setup service ran, but is not still running:
```
$ systemctl status piwik_setup_update.service
● piwik_setup_update.service
   Loaded: loaded (/nix/store/apalx5njnz03hwc0pbpbfp0ld21vqin7-unit-piwik_setup_update.service/piwik_setup_update.service; enabled; vendor preset: enabled)
   Active: inactive (dead) since Sun 2017-07-30 22:51:14 UTC; 4min 49s ago
  Process: 1731 ExecStart=/nix/store/knsy1sc49p83aasrf1jmczaj95ri1v2x-unit-script/bin/piwik_setup_update-start (code=exited, status=0/SUCCESS)
  Process: 1725 ExecStartPre=/nix/store/vg9kg58p7x5vlbppskcwfi0lc8i0m5l6-unit-script/bin/piwik_setup_update-pre-start (code=exited, status=0/SUCCESS)
 Main PID: 1731 (code=exited, status=0/SUCCESS)

Jul 30 22:51:14 piwik systemd[1]: Starting piwik_setup_update.service...
Jul 30 22:51:14 piwik systemd[1]: Started piwik_setup_update.service.
```
 
There is one thing I did remember over the weekend that might be relevant. I'm running this in NixOps to test it out before I start playing around on our main server, so I've turned off the various SSL / ACME options.
