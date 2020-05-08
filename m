From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeek: add zeek module and fix zeekctl to deploy it.
Date: Fri, 08 May 2020 03:15:07 +0000
Message-ID: <86494.c625606901@nixpkgs.nixlore.dev>
In-Reply-To: <86494@nixpkgs.nixlore.dev>
References: <86494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86494#issuecomment-625606901
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobim @marsam @pSub. ready to take a test for the maintainer. everything goes well.
Zeek's module  test setting:
```
services.zeek = {
  enable = true;
  standalone = true;
  interface = "eno1";
  listenAddress = "localhost";
  privateScript = ''                                                            
  @load /home/gtrun/project/hardenedlinux-zeek-script/scripts/zeek-query.zeek   
  '';
};                                                                              
```
- check privateScript loading Status:
```
more /var/lib/zeek/logs/current/loaded_scripts.log      
  /home/gtrun/project/hardenedlinux-zeek-script/scripts/zeek-query.zeek
/nix/store/g4al63qrpx8ckf6bkimam6w3wps1imav-zeek-3.0.5/share/zeek/zeekctl/standalone.zeek
  /var/lib/zeek/spool/installed-scripts-do-not-touch/auto/standalone-layout.zeek
  /nix/store/g4al63qrpx8ckf6bkimam6w3wps1imav-zeek-3.0.5/share/zeek/policy/misc/trim-trace-file.zeek
/nix/store/g4al63qrpx8ckf6bkimam6w3wps1imav-zeek-3.0.5/share/zeek/zeekctl/auto.zeek
  /var/lib/zeek/spool/installed-scripts-do-not-touch/auto/local-networks.zeek
```
- sudo systemctl status zeek.service
```
zeek.service - Zeek Daemon
     Loaded: loaded (/nix/store/nal9g7ih8idk27pajvdxbbid4y18mgsc-unit-zeek.service/zeek.service; enabled; vendor preset: enabled)
     Active: active (running) since Thu 2020-05-07 20:07:36 PDT; 1min 6s ago
    Process: 7985 ExecStartPre=/nix/store/xcs2xvn398hgsp0gz3slhlv02qljnhm0-unit-script-zeek-pre-start (code=exited, status=0/SUCCESS)
   Main PID: 8034 (bash)
         IP: 0B in, 0B out
      Tasks: 18 (limit: 4915)
     Memory: 82.4M
        CPU: 18.158s
     CGroup: /system.slice/zeek.service
             ├─8034 /nix/store/kgp3vq8l9yb8mzghbw83kyr3f26yqvsz-bash-4.4-p23/bin/bash /nix/store/zkrr30qd8acjdnwk89gp3fa6jjss4rdg-zeek-o>
             ├─8148 /nix/store/kgp3vq8l9yb8mzghbw83kyr3f26yqvsz-bash-4.4-p23/bin/bash /var/lib/zeek/scripts/run-zeek -1 -i eno1 -U .stat>
             └─8158 /nix/store/g4al63qrpx8ckf6bkimam6w3wps1imav-zeek-3.0.5/bin/zeek -i eno1 -U .status -p zeekctl -p zeekctl-live -p sta>

May 07 20:07:36 nixos bash[8042]: generating standalone-layout.zeek ...
May 07 20:07:36 nixos bash[8042]: generating local-networks.zeek ...
May 07 20:07:36 nixos bash[8042]: generating zeekctl-config.zeek ...
May 07 20:07:36 nixos bash[8042]: generating zeekctl-config.sh ...
May 07 20:07:36 nixos bash[8148]: max memory size         (kbytes, -m) unlimited
May 07 20:07:36 nixos bash[8148]: data seg size           (kbytes, -d) unlimited
May 07 20:07:36 nixos bash[8148]: virtual memory          (kbytes, -v) unlimited
May 07 20:07:36 nixos bash[8148]: core file size          (blocks, -c) unlimited
May 07 20:07:36 nixos bash[8158]: listening on eno1
May 07 20:07:46 nixos bash[8158]: 1588907266.826376 warning in /nix/store/g4al63qrpx8ckf6bkimam6w3wps1imav-zeek-3.0.5/share/zeek/base/mi
```
