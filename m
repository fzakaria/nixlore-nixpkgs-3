From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hyperv-daemons cannot find ip, awk, hv_get_dns_info, or hv_get_dhcp_info
Date: Tue, 06 Nov 2018 04:57:43 +0000
Message-ID: <48621.c436131251@nixpkgs.nixlore.dev>
In-Reply-To: <48621@nixpkgs.nixlore.dev>
References: <48621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48621#issuecomment-436131251
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing none of this:

```
[root@sin-util-1:~]# systemctl status hv-kvp
● hv-kvp.service - Hyper-V key-value pair (KVP) daemon
   Loaded: loaded (/nix/store/4xlhrbzjg1ndv5412kk73vmg1yr7qab1-hyperv-daemons-4.18.16-lib/lib/systemd/system/hv-kvp.service; linked; vendor preset: enabled)
   Active: active (running) since Wed 2018-10-31 17:38:58 +08; 5 days ago
 Main PID: 56317 (.hv_kvp_daemon-)
    Tasks: 1 (limit: 1120)
   Memory: 532.0K
      CPU: 49ms
   CGroup: /hyperv.slice/hv-kvp.service
           └─56317 /nix/store/rdhksz0c12k318885bs6j0snb531q4pi-hyperv-daemons-bin-4.18.16/bin/hv_kvp_daemon -n

Oct 31 17:38:58 sin-util-1 systemd[1]: Started Hyper-V key-value pair (KVP) daemon.
Oct 31 17:38:58 sin-util-1 KVP[56317]: KVP starting; pid is:56317
Oct 31 17:38:58 sin-util-1 KVP[56317]: KVP LIC Version: 3.1
```

Could you try with the latest kernel instead of 4.14?
