From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Samba failing to start
Date: Thu, 08 Feb 2018 16:27:57 +0000
Message-ID: <34743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34743
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On latest Nixos Unstable Small, samba fails to start.

### Steps to reproduce

Add samba config to your configuration.nix like this:

```
    # Samba
    services.samba = {
        enable = true;
        securityType = "user";
        syncPasswordsByPam = true;  # Enabling this will add a line directly after pam_unix.so.
                                    # Whenever a password is changed the samba password will be updated as well.
                                    # However, you still have to add the samba password once, using smbpasswd -a user.
        extraConfig = ''
            server string = ${mySecrets.hostname}
            netbios name = ${mySecrets.hostname}
            workgroup = WORKGROUP
            socket options = TCP_NODELAY IPTOS_LOWDELAY SO_KEEPALIVE
            hosts allow = 10.0.0. 10.8. 10.10. 10.200. localhost
            hosts deny = 0.0.0.0/0
            security = user
            name resolve order = hosts wins bcast
            wins support = yes
            guest account = nobody
            map to guest = bad user
        '';
        shares = {
            Video = {
                path = "/mnt/encZFS/Media/Video";
                browseable = "yes";
                "read only" = "no";
                "guest ok" = "no";
                "create mask" = "0644";
                "directory mask" = "0755";
                "force user" = "${mySecrets.user}";
                "force group" = "users";
            };
            Audio = {
                path = "/mnt/encZFS/Media/Audio";
                browseable = "yes";
                "read only" = "no";
                "guest ok" = "no";
                "create mask" = "0644";
                "directory mask" = "0755";
                "force user" = "${mySecrets.user}";
                "force group" = "users";
            };
        };
    };
```
and rebuild. It will fail with

```
● samba-nmbd.service - Samba Service Daemon nmbd                                                                                                                                                                                                                               
   Loaded: loaded (/nix/store/n3plx5k028f86r81f8sv0ijawqqimxgk-unit-samba-nmbd.service/samba-nmbd.service; enabled; vendor preset: enabled)                                                                                                                                    
   Active: failed (Result: exit-code) since Thu 2018-02-08 17:20:23 CET; 1s ago                                                                                                                                                                                                
  Process: 20317 ExecStart=/nix/store/5y5nalbxb10flc1ifqmgbf1hwgigi1x8-samba-4.7.4/sbin/nmbd --foreground --no-process-group (code=exited, status=1/FAILURE)                                                                                                                   
 Main PID: 20317 (code=exited, status=1/FAILURE)                                                                                                                                                                                                                               
                                                                                                                                                                                                                                                                               
Feb 08 17:20:23 servi systemd[1]: Starting Samba Service Daemon nmbd...                                                                                                                                                                                                        
Feb 08 17:20:23 servi systemd[1]: samba-nmbd.service: Main process exited, code=exited, status=1/FAILURE                                                                                                                                                                       
Feb 08 17:20:23 servi systemd[1]: Failed to start Samba Service Daemon nmbd.                                                                                                                                                                                                   
Feb 08 17:20:23 servi systemd[1]: samba-nmbd.service: Unit entered failed state.                                                                                                                                                                                               
Feb 08 17:20:23 servi systemd[1]: samba-nmbd.service: Failed with result 'exit-code'.                                                                                                                                                                                          
warning: error(s) occurred while switching to the new configuration
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.80, NixOS, 18.03pre127307.b6bcba6537a (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(hyper): `""`
 - channels(root): `"nixos-18.03pre127307.b6bcba6537a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`



However it still works when I boot into an older generation:

```
root@servi:~# systemctl status samba-smbd
● samba-smbd.service - Samba Service Daemon smbd
   Loaded: loaded (/nix/store/fvr4kny6yl0n6jgwp6iz301j143npx51-unit-samba-smbd.service/samba-smbd.service; enabled; vendor preset: enabled)
   Active: active (running) since Thu 2018-02-08 17:26:17 CET; 26s ago
 Main PID: 3934 (smbd)
   Status: "smbd: ready to serve connections..."
    Tasks: 4 (limit: 4915)
   CGroup: /system.slice/samba-smbd.service
           ├─3934 /nix/store/grzy4wmb35l9gnafyrmnzvabpwpzg3ka-samba-4.6.11/sbin/smbd -F
           ├─4353 /nix/store/grzy4wmb35l9gnafyrmnzvabpwpzg3ka-samba-4.6.11/sbin/smbd -F
           ├─4354 /nix/store/grzy4wmb35l9gnafyrmnzvabpwpzg3ka-samba-4.6.11/sbin/smbd -F
           └─4445 /nix/store/grzy4wmb35l9gnafyrmnzvabpwpzg3ka-samba-4.6.11/sbin/smbd -F

Feb 08 17:26:08 servi systemd[1]: Starting Samba Service Daemon smbd...
Feb 08 17:26:13 servi smbd[3934]: [2018/02/08 17:26:13.104466,  0] ../lib/util/become_daemon.c:124(daemon_ready)
Feb 08 17:26:13 servi smbd[3934]:   STATUS=daemon 'smbd' finished starting up and ready to serve connections
Feb 08 17:26:13 servi smbd[4445]: [2018/02/08 17:26:13.133156,  0] ../source3/printing/print_standard.c:71(std_pcap_cache_reload)
Feb 08 17:26:13 servi smbd[4445]:   Unable to open printcap file /etc/printcap for read!
Feb 08 17:26:17 servi systemd[1]: Started Samba Service Daemon smbd.
```

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.77, NixOS, 18.03pre126246.a4f433c03cc (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(hyper): `""`
 - channels(root): `"nixos-18.03pre127307.b6bcba6537a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34743
