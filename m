From: "tad-lispy" <tad-lispy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxd: 2.0.2 -> 2.12
Date: Wed, 02 Aug 2017 20:37:07 +0000
Message-ID: <25685.c319790870@nixpkgs.nixlore.dev>
In-Reply-To: <25685@nixpkgs.nixlore.dev>
References: <25685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25685#issuecomment-319790870
X-GitHub-Login: tad-lispy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't start a container (neither as `root` or normal user).

Here is my `/etc/nixos/configuration.nix`:
```nix
{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];
  networking.hostName = "macbook-pro-nixos";
  networking.networkmanager.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  virtualisation.lxd.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.extraUsers.tadeusz = {
    isNormalUser = true;
    uid = 1000;
    extraGroups = [ "wheel" "networkmanager" "lxd" ];
    shell = pkgs.zsh;
  };

  # The NixOS release to be compatible with for stateful data such as databases.
  system.stateVersion = "17.03";
}
```
I've left everything that can even remotely affect the LXD.

Here is a shell session log:
```sh
~ ⌚ 22:31:13                                                                                                                                                               
$ lxc --version                                                                                                                                                          ~ 
2.14                                                                                                                                                                                                                                                                                                                                                  
~ ⌚ 22:31:17                                                                                                                                                               
$ lxd --version                                                                                                                                                          ~ 
2.14                                                                                                                                                                       
                                                                                                                                                                           
~ ⌚ 22:31:21                                                                                                                                                               
$ lxc launch ubuntu:16.04 ubuntu-container                                                                                                                               ~ 
Creating ubuntu-container                                                                                                                                                  
Starting ubuntu-container                                                                                                                                                  
error: Error calling 'lxd forkstart ubuntu-container /var/lib/lxd/containers /var/log/lxd/ubuntu-container/lxc.conf': err='exit status 1'                                  
Try `lxc info --show-log local:ubuntu-container` for more info                                                                                                             
                                                                                                                                                                           
~ ⌚ 22:32:11                                                                                                                                                               
$ lxc info --show-log local:ubuntu-container                                                                                                                             ~ Name: ubuntu-container                                                                                                                                                     
Remote: unix:/var/lib/lxd/unix.socket                                                                                                                                      
Architecture: x86_64                                                                                                                                                       
Created: 2017/08/02 20:31 UTC                                                                                                                                              
Status: Stopped                                                                                                                                                            
Type: persistent                                                                                                                                                           
Profiles: default                                                                                                                                                          
                                                                                                                                                                           
Log:                                                                                                                                                                       
                                                                                                                                                                           
            lxc 20170802203206.280 DEBUG    lxc_monitor - monitor.c:lxc_monitord_spawn:330 - Going to wait for pid 1774.                                                   
            lxc 20170802203206.280 DEBUG    lxc_monitor - monitor.c:lxc_monitord_spawn:349 - Trying to sync with child process.                                            
            lxc 20170802203206.280 INFO     lxc_start - start.c:lxc_check_inherited:235 - Closed inherited fd: 3.                                                          
            lxc 20170802203206.280 INFO     lxc_start - start.c:lxc_check_inherited:235 - Closed inherited fd: 8.                                                          
            lxc 20170802203206.280 DEBUG    lxc_monitor - monitor.c:lxc_monitord_spawn:387 - Using pipe file descriptor 5 for monitord.                                    
            lxc 20170802203206.289 DEBUG    lxc_monitor - monitor.c:lxc_monitord_spawn:364 - Successfully synced with child process.                                       
            lxc 20170802203206.289 DEBUG    lxc_monitor - monitor.c:lxc_monitord_spawn:333 - Finished waiting on pid 1774.                                                 
            lxc 20170802203206.289 INFO     lxc_container - lxccontainer.c:do_lxcapi_start:802 - Attempting to set proc title to [lxc monitor] /var/lib/lxd/containers ubun
tu-container                                                                                                                                                               
            lxc 20170802203206.289 INFO     lxc_utils - utils.c:setproctitle:1506 - setting cmdline failed - Invalid argument                                              
            lxc 20170802203206.290 INFO     lxc_start - start.c:lxc_check_inherited:235 - Closed inherited fd: 8.                                                          
            lxc 20170802203206.290 INFO     lxc_lsm - lsm/lsm.c:lsm_init:48 - LSM security driver AppArmor                                                                 
            lxc 20170802203206.290 INFO     lxc_seccomp - seccomp.c:parse_config_v2:418 - processing: .kexec_load errno 1.
            lxc 20170802203206.290 INFO     lxc_seccomp - seccomp.c:parse_config_v2:590 - Adding native rule for kexec_load action 327681.
            lxc 20170802203206.290 INFO     lxc_seccomp - seccomp.c:parse_config_v2:593 - Adding compat rule for kexec_load action 327681.
            lxc 20170802203206.290 INFO     lxc_seccomp - seccomp.c:parse_config_v2:418 - processing: .open_by_handle_at errno 1.
            lxc 20170802203206.290 INFO     lxc_seccomp - seccomp.c:parse_config_v2:590 - Adding native rule for open_by_handle_at action 327681.
            lxc 20170802203206.290 INFO     lxc_seccomp - seccomp.c:parse_config_v2:593 - Adding compat rule for open_by_handle_at action 327681.
            lxc 20170802203206.290 INFO     lxc_seccomp - seccomp.c:parse_config_v2:418 - processing: .init_module errno 1.
            lxc 20170802203206.290 INFO     lxc_seccomp - seccomp.c:parse_config_v2:590 - Adding native rule for init_module action 327681.
            lxc 20170802203206.290 INFO     lxc_seccomp - seccomp.c:parse_config_v2:593 - Adding compat rule for init_module action 327681.
            lxc 20170802203206.290 INFO     lxc_seccomp - seccomp.c:parse_config_v2:418 - processing: .finit_module errno 1.
            lxc 20170802203206.290 INFO     lxc_seccomp - seccomp.c:parse_config_v2:590 - Adding native rule for finit_module action 327681.
            lxc 20170802203206.290 INFO     lxc_seccomp - seccomp.c:parse_config_v2:593 - Adding compat rule for finit_module action 327681.
            lxc 20170802203206.290 INFO     lxc_seccomp - seccomp.c:parse_config_v2:418 - processing: .delete_module errno 1.
            lxc 20170802203206.290 INFO     lxc_seccomp - seccomp.c:parse_config_v2:590 - Adding native rule for delete_module action 327681.
            lxc 20170802203206.290 INFO     lxc_seccomp - seccomp.c:parse_config_v2:593 - Adding compat rule for delete_module action 327681.
            lxc 20170802203206.290 INFO     lxc_seccomp - seccomp.c:parse_config_v2:603 - Merging in the compat Seccomp ctx into the main one.
            lxc 20170802203206.290 INFO     lxc_conf - conf.c:run_script_argv:427 - Executing script "/nix/store/pns5q1wwyy2f0glsrpnwrc4304lclw2p-lxd-2.0.2-bin/bin/lxd callhook /var/lib/lxd 7 start" for container "ubuntu-container", config section "lxc".
            lxc 20170802203206.290 DEBUG    lxc_monitor - monitor.c:lxc_monitord_spawn:330 - Going to wait for pid 1779.
            lxc 20170802203206.291 DEBUG    lxc_monitor - monitor.c:lxc_monitord_spawn:349 - Trying to sync with child process.
            lxc 20170802203206.291 INFO     lxc_start - start.c:lxc_check_inherited:235 - Closed inherited fd: 3.
            lxc 20170802203206.291 INFO     lxc_start - start.c:lxc_check_inherited:235 - Closed inherited fd: 8.
            lxc 20170802203206.291 DEBUG    lxc_monitor - monitor.c:lxc_monitord_spawn:387 - Using pipe file descriptor 5 for monitord.
            lxc 20170802203206.299 DEBUG    lxc_monitor - monitor.c:lxc_monitord_spawn:364 - Successfully synced with child process.
            lxc 20170802203206.300 DEBUG    lxc_monitor - monitor.c:lxc_monitord_spawn:333 - Finished waiting on pid 1779.
            lxc 20170802203206.300 INFO     lxc_monitor - monitor.c:lxc_monitor_sock_name:201 - using monitor socket name "lxc/d78a9d7e97b4b375//var/lib/lxd/containers" (length of socket name 44 must be <= 105)
            lxc 20170802203206.300 DEBUG    lxc_monitor - monitor.c:lxc_monitor_open:225 - opening monitor socket lxc/d78a9d7e97b4b375//var/lib/lxd/containers with len 44
            lxc 20170802203206.339 DEBUG    lxc_start - start.c:setup_signal_fd:273 - Set SIGCHLD handler with file descriptor: 5.
            lxc 20170802203206.339 INFO     lxc_confile - confile.c:config_idmap:1537 - read uid map: type u nsid 0 hostid 1000000 range 100000
            lxc 20170802203206.339 INFO     lxc_confile - confile.c:config_idmap:1537 - read uid map: type g nsid 0 hostid 1000000 range 100000
            lxc 20170802203206.339 DEBUG    console - console.c:lxc_console_peer_default:438 - process does not have a controlling terminal
            lxc 20170802203206.339 INFO     lxc_start - start.c:lxc_init:475 - Container "ubuntu-container" is initialized.
            lxc 20170802203206.339 DEBUG    lxc_start - start.c:__lxc_start:1325 - Not dropping CAP_SYS_BOOT or watching utmp.
            lxc 20170802203206.344 INFO     lxc_conf - conf.c:instantiate_veth:2709 - Retrieved mtu 1500 from vethK1CQKF
            lxc 20170802203206.344 ERROR    lxc_conf - conf.c:instantiate_veth:2728 - failed to attach 'veth722Y17' to the bridge 'lxdbr0': Operation not permitted
            lxc 20170802203206.352 ERROR    lxc_conf - conf.c:lxc_create_network:3021 - failed to create netdev
            lxc 20170802203206.352 ERROR    lxc_start - start.c:lxc_spawn:1099 - Failed to create the network.
            lxc 20170802203206.352 ERROR    lxc_start - start.c:__lxc_start:1354 - Failed to spawn container "ubuntu-container".
            lxc 20170802203206.352 INFO     lxc_conf - conf.c:run_script_argv:427 - Executing script "/nix/store/pns5q1wwyy2f0glsrpnwrc4304lclw2p-lxd-2.0.2-bin/bin/lxd callhook /var/lib/lxd 7 stop" for container "ubuntu-container", config section "lxc".
            lxc 20170802203206.371 WARN     lxc_commands - commands.c:lxc_cmd_rsp_recv:177 - Command get_cgroup failed to receive response: Connection reset by peer.
            lxc 20170802203206.371 WARN     lxc_commands - commands.c:lxc_cmd_rsp_recv:177 - Command get_cgroup failed to receive response: Connection reset by peer.
            lxc 20170802203206.372 INFO     lxc_confile - confile.c:config_idmap:1537 - read uid map: type u nsid 0 hostid 1000000 range 100000
            lxc 20170802203206.372 INFO     lxc_confile - confile.c:config_idmap:1537 - read uid map: type g nsid 0 hostid 1000000 range 100000
            lxc 20170802203219.573 INFO     lxc_confile - confile.c:config_idmap:1537 - read uid map: type u nsid 0 hostid 1000000 range 100000
            lxc 20170802203219.573 INFO     lxc_confile - confile.c:config_idmap:1537 - read uid map: type g nsid 0 hostid 1000000 range 100000
            lxc 20170802203219.577 INFO     lxc_confile - confile.c:config_idmap:1537 - read uid map: type u nsid 0 hostid 1000000 range 100000
            lxc 20170802203219.577 INFO     lxc_confile - confile.c:config_idmap:1537 - read uid map: type g nsid 0 hostid 1000000 range 100000


~ ⌚ 22:32:19
$ lxc network list                                                                                                                                                       ~
+--------+----------+---------+-------------+---------+
|  NAME  |   TYPE   | MANAGED | DESCRIPTION | USED BY |
+--------+----------+---------+-------------+---------+
| wlp3s0 | physical | NO      |             | 0       |
+--------+----------+---------+-------------+---------+

~ ⌚ 22:32:31
$ ifconfig                                                                                                                                                               ~
lo: flags=73<UP,LOOPBACK,RUNNING>  mtu 65536
        inet 127.0.0.1  netmask 255.0.0.0
        inet6 ::1  prefixlen 128  scopeid 0x10<host>
        loop  txqueuelen 1  (Local Loopback)
        RX packets 757  bytes 71143 (69.4 KiB)
        RX errors 0  dropped 0  overruns 0  frame 0
        TX packets 757  bytes 71143 (69.4 KiB)
        TX errors 0  dropped 0 overruns 0  carrier 0  collisions 0

vboxnet0: flags=4099<UP,BROADCAST,MULTICAST>  mtu 1500
        inet 192.168.56.1  netmask 255.255.255.0  broadcast 0.0.0.0
        ether 0a:00:27:00:00:00  txqueuelen 1000  (Ethernet)
        RX packets 0  bytes 0 (0.0 B)
        RX errors 0  dropped 0  overruns 0  frame 0
        TX packets 0  bytes 0 (0.0 B)
        TX errors 0  dropped 0 overruns 0  carrier 0  collisions 0

wlp3s0: flags=4163<UP,BROADCAST,RUNNING,MULTICAST>  mtu 1500
        inet 192.168.43.212  netmask 255.255.255.0  broadcast 192.168.43.255
        inet6 fe80::cd15:744c:de86:ff16  prefixlen 64  scopeid 0x20<link>
        ether f4:5c:89:9f:d0:0d  txqueuelen 1000  (Ethernet)
        RX packets 1576  bytes 1230552 (1.1 MiB)
        RX errors 0  dropped 0  overruns 0  frame 0
        TX packets 1323  bytes 152385 (148.8 KiB)
        TX errors 0  dropped 0 overruns 0  carrier 0  collisions 0
```
I'm probably missing something very obvious - as I've mentioned I'm new to both technologies. One thing I've noticed is that there is no `lxdbr0` bridge network.

*edit: not all the shell log got pasted in*
