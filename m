From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Login fails with lightdm
Date: Sat, 23 May 2015 01:52:53 +0000
Message-ID: <7902.c104814481@nixpkgs.nixlore.dev>
In-Reply-To: <7902@nixpkgs.nixlore.dev>
References: <7902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7902#issuecomment-104814481
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just switched onto current master and still a problem. It does let me back into lightdm though. Pasting `journalctl -l -e` from the first mention of X11 without omissions. Going to try reverting the commit above and rebuild.

```
May 23 02:41:53 lenalee systemd[1]: Started X11 Server.
May 23 02:41:53 lenalee systemd[1]: Starting Redshift colour temperature adjuster...
May 23 02:41:53 lenalee systemd[1]: Started Redshift colour temperature adjuster.
May 23 02:41:53 lenalee systemd[1]: Starting D-Bus System Message Bus...
May 23 02:41:53 lenalee systemd[1]: Started D-Bus System Message Bus.
May 23 02:41:53 lenalee dbus-daemon[524]: Unknown username "systemd-resolve" in message bus configuration file
May 23 02:41:53 lenalee dbus[524]: [system] Activating via systemd: service name='org.freedesktop.login1' unit='dbus-org.freedesktop.login1.service'
May 23 02:41:53 lenalee ntpd[503]: proto: precision = 0.060 usec (-24)
May 23 02:41:53 lenalee redshift[522]: `RANDR Query Version' returned error -1
May 23 02:41:53 lenalee redshift[522]: Initialization of randr failed.
May 23 02:41:53 lenalee redshift[522]: Trying next method...
May 23 02:41:53 lenalee redshift[522]: X request failed: XOpenDisplay
May 23 02:41:53 lenalee redshift[522]: Initialization of vidmode failed.
May 23 02:41:53 lenalee redshift[522]: Trying next method...
May 23 02:41:53 lenalee redshift[522]: No more methods to try.
May 23 02:41:53 lenalee systemd[1]: redshift.service: main process exited, code=exited, status=1/FAILURE
May 23 02:41:53 lenalee systemd[1]: Unit redshift.service entered failed state.
May 23 02:41:53 lenalee systemd[1]: redshift.service failed.
May 23 02:41:53 lenalee ntpd[503]: Listen and drop on 0 v6wildcard [::]:123
May 23 02:41:53 lenalee ntpd[503]: Listen and drop on 1 v4wildcard 0.0.0.0:123
May 23 02:41:53 lenalee systemd[1]: Started Name Service Cache Daemon.
May 23 02:41:53 lenalee systemd[1]: Starting User and Group Name Lookups.
May 23 02:41:53 lenalee systemd[1]: Reached target User and Group Name Lookups.
May 23 02:41:53 lenalee systemd[1]: Starting Login Service...
May 23 02:41:53 lenalee systemd[1]: Starting Host and Network Name Lookups.
May 23 02:41:53 lenalee systemd[1]: Reached target Host and Network Name Lookups.
May 23 02:41:53 lenalee mountd-pre-start[496]: exporting 192.168.1.10:/export/tomoyo
May 23 02:41:53 lenalee mountd-pre-start[496]: exporting 192.168.1.10:/export/sen
May 23 02:41:53 lenalee mountd-pre-start[496]: exporting 192.168.1.10:/export/mafuyu
May 23 02:41:53 lenalee mountd-pre-start[496]: exporting 192.168.1.10:/export/kotomi
May 23 02:41:53 lenalee mountd-pre-start[496]: exporting 192.168.1.10:/export
May 23 02:41:53 lenalee systemd[1]: Started NFSv4 ID Mapping Daemon.
May 23 02:41:53 lenalee dbus[524]: [system] Successfully activated service 'org.freedesktop.login1'
May 23 02:41:53 lenalee systemd-logind[541]: Watching system buttons on /dev/input/event2 (Power Button)
May 23 02:41:53 lenalee systemd-logind[541]: Watching system buttons on /dev/input/event1 (Sleep Button)
May 23 02:41:53 lenalee systemd-logind[541]: New seat seat0.
May 23 02:41:53 lenalee systemd[1]: Started Login Service.
May 23 02:41:53 lenalee display-manager-start[520]: ** (lightdm:520): WARNING **: Error getting user list from org.freedesktop.Accounts: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.Accounts was not provided by any .service files
May 23 02:41:53 lenalee systemd[1]: redshift.service holdoff time over, scheduling restart.
May 23 02:41:53 lenalee systemd[1]: Stopping Redshift colour temperature adjuster...
May 23 02:41:53 lenalee systemd[1]: Starting Redshift colour temperature adjuster...
May 23 02:41:53 lenalee systemd[1]: Started Redshift colour temperature adjuster.
May 23 02:41:53 lenalee acpid[504]: client connected from 552[0:0]
May 23 02:41:53 lenalee acpid[504]: 1 client rule loaded
May 23 02:41:53 lenalee kernel: e1000e 0000:00:19.0: irq 30 for MSI/MSI-X
May 23 02:41:53 lenalee network-addresses-enp0s25-start[442]: checking ip 192.168.1.11/24...
May 23 02:41:53 lenalee kernel: e1000e 0000:00:19.0: irq 30 for MSI/MSI-X
May 23 02:41:53 lenalee kernel: IPv6: ADDRCONF(NETDEV_UP): enp0s25: link is not ready
May 23 02:41:53 lenalee ntpd[503]: Listen normally on 2 lo 127.0.0.1:123
May 23 02:41:53 lenalee ntpd[503]: Listen normally on 3 lo [::1]:123
May 23 02:41:53 lenalee ntpd[503]: Listening on routing socket on fd #20 for interface updates
May 23 02:41:53 lenalee network-addresses-enp0s25-start[442]: added ip 192.168.1.11/24...
May 23 02:41:53 lenalee systemd[1]: Starting Services Requiring IP Connectivity.
May 23 02:41:53 lenalee systemd[1]: Reached target Services Requiring IP Connectivity.
May 23 02:41:53 lenalee systemd[1]: Started Address configuration of enp0s25.
May 23 02:41:53 lenalee systemd[1]: Starting All Network Interfaces.
May 23 02:41:53 lenalee systemd[1]: Reached target All Network Interfaces.
May 23 02:41:53 lenalee systemd[1]: Starting Networking Setup...
May 23 02:41:53 lenalee kernel: nvidia 0000:01:00.0: irq 32 for MSI/MSI-X
May 23 02:41:53 lenalee sshd[569]: Server listening on 0.0.0.0 port 22.
May 23 02:41:53 lenalee sshd[569]: Server listening on :: port 22.
May 23 02:41:53 lenalee systemd[1]: Started SSH Daemon.
May 23 02:41:53 lenalee systemd[1]: Started NFSv3 Mount Daemon.
May 23 02:41:53 lenalee systemd[1]: Starting NFS Server...
May 23 02:41:53 lenalee rpc.mountd[574]: Version 1.2.5 starting
May 23 02:41:53 lenalee nfsd-start[575]: fs.nfs.nlm_tcpport = 0
May 23 02:41:53 lenalee nfsd-start[575]: fs.nfs.nlm_udpport = 0
May 23 02:41:53 lenalee systemd[1]: Stopping Name Service Cache Daemon...
May 23 02:41:53 lenalee systemd[1]: Starting Name Service Cache Daemon...
May 23 02:41:53 lenalee systemd[1]: Started Name Service Cache Daemon.
May 23 02:41:53 lenalee kernel: NFSD: Using /var/lib/nfs/v4recovery as the NFSv4 state recovery directory
May 23 02:41:53 lenalee systemd[1]: Started Networking Setup.
May 23 02:41:53 lenalee systemd[1]: Starting Extra networking commands....
May 23 02:41:53 lenalee kernel: NFSD: starting 90-second grace period (net ffffffff818a4e40)
May 23 02:41:53 lenalee systemd[1]: Started NFS Server.
May 23 02:41:53 lenalee systemd[1]: Starting NFSv3 Network Status Monitor...
May 23 02:41:54 lenalee statd-pre-start[648]: sm-notify: Version 1.2.5 starting
May 23 02:41:54 lenalee statd-pre-start[648]: sm-notify: No hosts to notify; exiting
May 23 02:41:54 lenalee systemd[1]: Started Extra networking commands..
May 23 02:41:54 lenalee systemd[1]: Starting Network.
May 23 02:41:54 lenalee systemd[1]: Reached target Network.
May 23 02:41:54 lenalee systemd[1]: Starting Network is Online.
May 23 02:41:54 lenalee systemd[1]: Reached target Network is Online.
May 23 02:41:54 lenalee rpc.statd[657]: Version 1.2.5 starting
May 23 02:41:54 lenalee rpc.statd[657]: Flags: TI-RPC
May 23 02:41:54 lenalee rpc.statd[657]: Running as root.  chown /var/lib/nfs to choose different user
May 23 02:41:54 lenalee systemd[1]: Started NFSv3 Network Status Monitor.
May 23 02:41:54 lenalee systemd[1]: Starting Remote File Systems (Pre).
May 23 02:41:54 lenalee systemd[1]: Reached target Remote File Systems (Pre).
May 23 02:41:54 lenalee systemd[1]: Mounting /mnt/yami...
May 23 02:41:54 lenalee systemd[1]: Mounting /mnt/mikan...
May 23 02:41:54 lenalee systemd[1]: Mounting /mnt/hitagi...
May 23 02:41:54 lenalee kernel: FS-Cache: Loaded
May 23 02:41:54 lenalee kernel: FS-Cache: Netfs 'nfs' registered for caching
May 23 02:41:54 lenalee kernel: Key type dns_resolver registered
May 23 02:41:54 lenalee kernel: NFS: Registering the id_resolver key type
May 23 02:41:54 lenalee kernel: Key type id_resolver registered
May 23 02:41:54 lenalee kernel: Key type id_legacy registered
May 23 02:41:54 lenalee acpid[504]: client connected from 552[0:0]
May 23 02:41:54 lenalee acpid[504]: 1 client rule loaded
May 23 02:41:54 lenalee redshift[561]: Using method `randr'.
May 23 02:41:54 lenalee display-manager-start[520]: ** (process:690): WARNING **: Error getting user list from org.freedesktop.Accounts: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.Accounts was not provided by any .service files
May 23 02:41:54 lenalee lightdm[690]: pam_env(lightdm-greeter:setcred): Unable to open env file: /etc/environment: No such file or directory
May 23 02:41:54 lenalee lightdm[690]: pam_unix(lightdm-greeter:session): session opened for user lightdm by (uid=0)
May 23 02:41:54 lenalee systemd[1]: Starting user-78.slice.
May 23 02:41:54 lenalee systemd[1]: Created slice user-78.slice.
May 23 02:41:54 lenalee systemd-logind[541]: New session c1 of user lightdm.
May 23 02:41:55 lenalee ntpd[503]: Listen normally on 4 enp0s25 192.168.1.11:123
May 23 02:41:55 lenalee ntpd[503]: new interface(s) found: waking up resolver
May 23 02:41:55 lenalee kernel: e1000e: enp0s25 NIC Link is Up 1000 Mbps Full Duplex, Flow Control: Rx/Tx
May 23 02:41:55 lenalee kernel: IPv6: ADDRCONF(NETDEV_CHANGE): enp0s25: link becomes ready
May 23 02:41:56 lenalee systemd[1]: Mounted /mnt/hitagi.
May 23 02:41:56 lenalee systemd[1]: Mounted /mnt/mikan.
May 23 02:41:56 lenalee systemd[1]: Mounted /mnt/yami.
May 23 02:41:56 lenalee systemd[1]: Starting Remote File Systems.
May 23 02:41:56 lenalee systemd[1]: Reached target Remote File Systems.
May 23 02:41:56 lenalee systemd[1]: Starting Permit User Sessions...
May 23 02:41:56 lenalee systemd[1]: Started Permit User Sessions.
May 23 02:41:56 lenalee systemd[1]: Starting Session c1 of user lightdm.
May 23 02:41:56 lenalee systemd[1]: Started Session c1 of user lightdm.
May 23 02:41:56 lenalee systemd[1]: Starting User Manager for UID 78...
May 23 02:41:56 lenalee systemd[1]: Starting Getty on tty1...
May 23 02:41:56 lenalee systemd[1]: Started Getty on tty1.
May 23 02:41:56 lenalee systemd[1]: Starting Login Prompts.
May 23 02:41:56 lenalee systemd[1]: Reached target Login Prompts.
May 23 02:41:56 lenalee systemd[1]: Starting Multi-User System.
May 23 02:41:56 lenalee systemd[1]: Reached target Multi-User System.
May 23 02:41:56 lenalee systemd[1]: Starting Graphical Interface.
May 23 02:41:56 lenalee systemd[1]: Reached target Graphical Interface.
May 23 02:41:56 lenalee systemd[699]: pam_unix(systemd-user:session): session opened for user lightdm by (uid=0)
May 23 02:41:56 lenalee systemd[699]: Starting Paths.
May 23 02:41:56 lenalee systemd[699]: Reached target Paths.
May 23 02:41:56 lenalee systemd[699]: Starting Timers.
May 23 02:41:56 lenalee systemd[699]: Reached target Timers.
May 23 02:41:56 lenalee systemd[699]: Starting Sockets.
May 23 02:41:56 lenalee systemd[699]: Reached target Sockets.
May 23 02:41:56 lenalee systemd[699]: Starting Basic System.
May 23 02:41:56 lenalee systemd[699]: Reached target Basic System.
May 23 02:41:56 lenalee systemd[699]: Starting Default.
May 23 02:41:56 lenalee systemd[699]: Reached target Default.
May 23 02:41:56 lenalee systemd[699]: Startup finished in 8ms.
May 23 02:41:56 lenalee systemd[1]: Started User Manager for UID 78.
May 23 02:41:56 lenalee systemd[1]: Startup finished in 1.970s (kernel) + 17.544s (userspace) = 19.515s.
May 23 02:41:57 lenalee ntpd[503]: bind(24) AF_INET6 fe80::21c:c0ff:fe66:2996%2#123 flags 0x11 failed: Cannot assign requested address
May 23 02:41:57 lenalee ntpd[503]: unable to create socket on enp0s25 (5) for fe80::21c:c0ff:fe66:2996%2#123
May 23 02:41:57 lenalee ntpd[503]: failed to init interface for address fe80::21c:c0ff:fe66:2996%2
May 23 02:41:59 lenalee ntpd[503]: Listen normally on 6 enp0s25 [fe80::21c:c0ff:fe66:2996%2]:123
May 23 02:41:59 lenalee ntpd[503]: new interface(s) found: waking up resolver
May 23 02:42:37 lenalee display-manager-start[520]: ** (process:713): WARNING **: Error getting user list from org.freedesktop.Accounts: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.Accounts was not provided by any .service files
May 23 02:42:37 lenalee lightdm[713]: PAM pam_putenv: no variable indicated
May 23 02:42:37 lenalee lightdm[713]: PAM pam_putenv: no variable indicated
May 23 02:42:37 lenalee lightdm[713]: PAM pam_putenv: no variable indicated
May 23 02:42:37 lenalee lightdm[713]: PAM pam_putenv: no variable indicated
May 23 02:42:37 lenalee lightdm[713]: PAM pam_putenv: no variable indicated
May 23 02:42:37 lenalee lightdm[713]: PAM pam_putenv: no variable indicated
May 23 02:42:37 lenalee lightdm[713]: PAM pam_putenv: no variable indicated
May 23 02:42:37 lenalee lightdm[713]: PAM pam_putenv: no variable indicated
May 23 02:42:37 lenalee lightdm[713]: PAM pam_putenv: no variable indicated
May 23 02:42:37 lenalee lightdm[713]: PAM pam_putenv: no variable indicated
May 23 02:42:37 lenalee lightdm[713]: PAM pam_putenv: no variable indicated
May 23 02:42:37 lenalee systemd[1]: display-manager.service: main process exited, code=killed, status=6/ABRT
May 23 02:42:37 lenalee systemd[1]: Unit display-manager.service entered failed state.
May 23 02:42:37 lenalee systemd[1]: display-manager.service failed.
May 23 02:42:37 lenalee acpid[504]: client 552[0:0] has disconnected
May 23 02:42:37 lenalee acpid[504]: client 552[0:0] has disconnected
May 23 02:42:38 lenalee systemd[1]: display-manager.service holdoff time over, scheduling restart.
May 23 02:42:38 lenalee systemd[1]: Stopping Redshift colour temperature adjuster...
May 23 02:42:38 lenalee lightdm[690]: pam_unix(lightdm-greeter:session): session closed for user lightdm
May 23 02:42:38 lenalee lightdm[690]: pam_env(lightdm-greeter:setcred): Unable to open env file: /etc/environment: No such file or directory
May 23 02:42:38 lenalee systemd-logind[541]: Removed session c1.
May 23 02:42:38 lenalee systemd[1]: Stopping User Manager for UID 78...
May 23 02:42:38 lenalee systemd[699]: Stopping Default.
May 23 02:42:38 lenalee systemd[699]: Stopped target Default.
May 23 02:42:38 lenalee systemd[699]: Stopping Basic System.
May 23 02:42:38 lenalee systemd[699]: Stopped target Basic System.
May 23 02:42:38 lenalee systemd[699]: Stopping Paths.
May 23 02:42:38 lenalee systemd[699]: Stopped target Paths.
May 23 02:42:38 lenalee systemd[699]: Stopping Timers.
May 23 02:42:38 lenalee systemd[699]: Stopped target Timers.
May 23 02:42:38 lenalee systemd[699]: Stopping Sockets.
May 23 02:42:38 lenalee systemd[699]: Stopped target Sockets.
May 23 02:42:38 lenalee systemd[699]: Starting Shutdown.
May 23 02:42:38 lenalee systemd[699]: Reached target Shutdown.
May 23 02:42:38 lenalee systemd[699]: Starting Exit the Session...
May 23 02:42:38 lenalee systemd[699]: Received SIGRTMIN+24 from PID 719 (kill).
May 23 02:42:38 lenalee systemd[701]: pam_unix(systemd-user:session): session closed for user lightdm
May 23 02:42:38 lenalee systemd[1]: Stopped User Manager for UID 78.
May 23 02:42:38 lenalee systemd[1]: Stopping user-78.slice.
May 23 02:42:38 lenalee systemd[1]: Removed slice user-78.slice.
May 23 02:42:40 lenalee systemd[1]: Stopping X11 Server...
May 23 02:42:40 lenalee systemd[1]: Starting X11 Server...
May 23 02:42:40 lenalee systemd[1]: Started X11 Server.
May 23 02:42:40 lenalee systemd[1]: Starting Redshift colour temperature adjuster...
May 23 02:42:40 lenalee systemd[1]: Started Redshift colour temperature adjuster.
May 23 02:42:40 lenalee redshift[729]: `RANDR Query Version' returned error -1
May 23 02:42:40 lenalee redshift[729]: Initialization of randr failed.
May 23 02:42:40 lenalee redshift[729]: Trying next method...
May 23 02:42:40 lenalee redshift[729]: X request failed: XOpenDisplay
May 23 02:42:40 lenalee redshift[729]: Initialization of vidmode failed.
May 23 02:42:40 lenalee redshift[729]: Trying next method...
May 23 02:42:40 lenalee redshift[729]: No more methods to try.
May 23 02:42:40 lenalee systemd[1]: redshift.service: main process exited, code=exited, status=1/FAILURE
May 23 02:42:40 lenalee systemd[1]: Unit redshift.service entered failed state.
May 23 02:42:40 lenalee systemd[1]: redshift.service failed.
May 23 02:42:40 lenalee display-manager-start[728]: ** (lightdm:728): WARNING **: Error getting user list from org.freedesktop.Accounts: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.Accounts was not provided by any .service files
May 23 02:42:40 lenalee acpid[504]: client connected from 736[0:0]
May 23 02:42:40 lenalee acpid[504]: 1 client rule loaded
May 23 02:42:40 lenalee kernel: nvidia 0000:01:00.0: irq 32 for MSI/MSI-X
May 23 02:42:40 lenalee systemd[1]: redshift.service holdoff time over, scheduling restart.
May 23 02:42:40 lenalee systemd[1]: Stopping Redshift colour temperature adjuster...
May 23 02:42:40 lenalee systemd[1]: Starting Redshift colour temperature adjuster...
May 23 02:42:40 lenalee systemd[1]: Started Redshift colour temperature adjuster.
May 23 02:42:40 lenalee acpid[504]: client connected from 736[0:0]
May 23 02:42:40 lenalee acpid[504]: 1 client rule loaded
May 23 02:42:40 lenalee redshift[744]: Using method `randr'.
May 23 02:42:40 lenalee display-manager-start[728]: ** (process:749): WARNING **: Error getting user list from org.freedesktop.Accounts: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.Accounts was not provided by any .service files
May 23 02:42:40 lenalee lightdm[749]: pam_env(lightdm-greeter:setcred): Unable to open env file: /etc/environment: No such file or directory
May 23 02:42:40 lenalee lightdm[749]: pam_unix(lightdm-greeter:session): session opened for user lightdm by (uid=0)
May 23 02:42:40 lenalee systemd[1]: Starting user-78.slice.
May 23 02:42:40 lenalee systemd[1]: Created slice user-78.slice.
May 23 02:42:40 lenalee systemd[1]: Starting User Manager for UID 78...
May 23 02:42:40 lenalee systemd[1]: Starting Session c2 of user lightdm.
May 23 02:42:40 lenalee systemd[1]: Started Session c2 of user lightdm.
May 23 02:42:40 lenalee systemd[752]: pam_unix(systemd-user:session): session opened for user lightdm by (uid=0)
May 23 02:42:40 lenalee systemd-logind[541]: New session c2 of user lightdm.
May 23 02:42:40 lenalee systemd[752]: Starting Paths.
May 23 02:42:40 lenalee systemd[752]: Reached target Paths.
May 23 02:42:40 lenalee systemd[752]: Starting Timers.
May 23 02:42:40 lenalee systemd[752]: Reached target Timers.
May 23 02:42:40 lenalee systemd[752]: Starting Sockets.
May 23 02:42:40 lenalee systemd[752]: Reached target Sockets.
May 23 02:42:40 lenalee systemd[752]: Starting Basic System.
May 23 02:42:40 lenalee systemd[752]: Reached target Basic System.
May 23 02:42:40 lenalee systemd[752]: Starting Default.
May 23 02:42:40 lenalee systemd[752]: Reached target Default.
May 23 02:42:40 lenalee systemd[752]: Startup finished in 6ms.
May 23 02:42:40 lenalee systemd[1]: Started User Manager for UID 78.
May 23 02:43:16 lenalee acpid[504]: client 736[0:0] has disconnected
May 23 02:43:19 lenalee acpid[504]: client 736[0:0] has disconnected
May 23 02:43:23 lenalee login[700]: pam_unix(login:session): session opened for user root by LOGIN(uid=0)
May 23 02:43:23 lenalee systemd[1]: Starting user-0.slice.
May 23 02:43:23 lenalee systemd[1]: Created slice user-0.slice.
May 23 02:43:23 lenalee systemd[1]: Starting User Manager for UID 0...
May 23 02:43:23 lenalee systemd-logind[541]: New session 3 of user root.
May 23 02:43:23 lenalee systemd[1]: Starting Session 3 of user root.
May 23 02:43:23 lenalee systemd[1]: Started Session 3 of user root.
May 23 02:43:23 lenalee systemd[763]: pam_unix(systemd-user:session): session opened for user root by (uid=0)
May 23 02:43:23 lenalee systemd[763]: Starting Paths.
May 23 02:43:23 lenalee systemd[763]: Reached target Paths.
May 23 02:43:23 lenalee systemd[763]: Starting Timers.
May 23 02:43:23 lenalee systemd[763]: Reached target Timers.
May 23 02:43:23 lenalee systemd[763]: Starting Sockets.
May 23 02:43:23 lenalee systemd[763]: Reached target Sockets.
May 23 02:43:23 lenalee systemd[763]: Starting Basic System.
May 23 02:43:23 lenalee systemd[763]: Reached target Basic System.
May 23 02:43:23 lenalee systemd[763]: Starting Default.
May 23 02:43:23 lenalee systemd[763]: Reached target Default.
May 23 02:43:23 lenalee systemd[763]: Startup finished in 10ms.
May 23 02:43:23 lenalee systemd[1]: Started User Manager for UID 0.
May 23 02:43:23 lenalee login[767]: ROOT LOGIN  on '/dev/tty1'
```
