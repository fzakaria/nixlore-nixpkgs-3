From: "tad-lispy" <tad-lispy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running LXD > 2.3 on NixOS
Date: Sat, 05 Aug 2017 17:08:44 +0000
Message-ID: <27967.c320455353@nixpkgs.nixlore.dev>
In-Reply-To: <27967@nixpkgs.nixlore.dev>
References: <27967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27967#issuecomment-320455353
X-GitHub-Login: tad-lispy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After manually creating `lxdbr0` network:

```sh
sudo ip link add name lxdbr0 type bridge
sudo ip link set lxdbr0 up
```

I got a following errors:

```
$ lxc info --show-log local:ubuntu-container                                                                                    
Name: ubuntu-container
Remote: unix:/var/lib/lxd/unix.socket
Architecture: x86_64
Created: 2017/08/02 20:31 UTC
Status: Stopped
Type: persistent
Profiles: default
                                                                                                                                
Log:
            [...]
            lxc 20170805162652.977 WARN     lxc_apparmor - lsm/apparmor.c:apparmor_process_label_set:218 - Incomplete AppArmor support in your kernel
            lxc 20170805162652.977 ERROR    lxc_apparmor - lsm/apparmor.c:apparmor_process_label_set:234 - No such file or directory - failed to change apparmor profile to lxc-container-default-cgns
            lxc 20170805162652.977 ERROR    lxc_sync - sync.c:__sync_wait:57 - An error occurred in another process (expected sequence number 5)
            lxc 20170805162652.977 ERROR    lxc_start - start.c:__lxc_start:1354 - Failed to spawn container "ubuntu-container".
            [...]

```

This I was able to fix by adding AppArmor settings kindly provided by @mt-caret in #25280.

Now I am able to start containers 🍾 

Next steps are:

  - [ ] make sure the bridge exists through NixOS configuration
  - [ ] that containers are attached to a bridged network (seems like currently they are not)
  - [ ] setting DNSMasq to resolve their names.
