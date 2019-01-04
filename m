From: "rowhit" <rowhit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Run NixOS inside LXC container on Ubuntu 14.04 as host
Date: Fri, 04 Jan 2019 00:25:25 +0000
Message-ID: <9735.c451321019@nixpkgs.nixlore.dev>
In-Reply-To: <9735@nixpkgs.nixlore.dev>
References: <9735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9735#issuecomment-451321019
X-GitHub-Login: rowhit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried running the steps mentioned above by @rejsmont. I have made the appropriate change to the config as well:

```lxc profile show default-nix
config:
  raw.lxc: |-
    lxc.init.cmd = /init
    lxc.apparmor.allow_incomplete = 1
description: Default LXD profile for NixOS
devices:
  eth0:
    nictype: bridged
    parent: lxdbr0
    type: nic
  root:
    path: /
    pool: default
    type: disk
name: default-nix
used_by:
- /1.0/containers/nixos-first
```

But still I receive the following error:
```lxc info --show-log local:nixos-first
Name: nixos-first
Remote: unix://
Architecture: x86_64
Created: 2019/01/04 00:24 UTC
Status: Stopped
Type: persistent
Profiles: default-nix

Log:

lxc nixos-first 20190104002421.441 ERROR    conf - conf.c:run_buffer:335 - Script exited with status 1                                                                       
lxc nixos-first 20190104002421.441 ERROR    start - start.c:lxc_init:859 - Failed to run lxc.hook.pre-start for container "nixos-first"                                      
lxc nixos-first 20190104002421.442 ERROR    start - start.c:__lxc_start:1905 - Failed to initialize container "nixos-first"                                                  
lxc nixos-first 20190104002421.442 ERROR    lxccontainer - lxccontainer.c:wait_on_daemonized_start:833 - No such file or directory - Failed to receive the container state  
```
