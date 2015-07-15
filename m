From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: network-manager: link-local ip connections do not work
Date: Wed, 15 Jul 2015 00:07:05 +0000
Message-ID: <8824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8824
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To reproduce: create new (ethernet) connection, with ip4 set to link-local.
When `up`ing the connection, the following errors are thrown:
```
~> nmcli con up crossover
Error: Connection activation failed: Active connection removed before it was initialized

Jul 15 02:01:54 katara NetworkManager[19954]: <warn>  (enp0s25): Activation: Stage 3 of 5 (IP Configure Start) failed to start avahi-autoipd: not found
Jul 15 02:01:54 katara NetworkManager[19954]: <warn>  (enp0s25): Activation: failed for connection 'crossover'
```
An `strace` reveals the problem:
```
access("/sbin/avahi-autoipd", X_OK)     = -1 ENOENT (No such file or directory)
access("/usr/sbin/avahi-autoipd", X_OK) = -1 ENOENT (No such file or directory)
access("/usr/local/sbin/avahi-autoipd", X_OK) = -1 ENOENT (No such file or directory)
access("/bin/avahi-autoipd", X_OK)      = -1 ENOENT (No such file or directory)
access("/usr/bin/avahi-autoipd", X_OK)  = -1 ENOENT (No such file or directory)
access("/usr/local/bin/avahi-autoipd", X_OK) = -1 ENOENT (No such file or directory)
```
I thought the following would fix it (`network-manager/default.nix`):
```
    substituteInPlace src/devices/nm-device.c --replace '("avahi-autoipd", NULL, NULL)' '("avahi-autoipd", &"${avahi}/sbin/avahi-autoipd", NULL)'
```
but this creates a new problem:
```
Jul 15 01:56:30 katara NetworkManager[17223]: Failed to find user 'avahi-autoipd'.
Jul 15 01:56:30 katara NetworkManager[17223]: <error> [1436918190.768417] [NetworkManagerUtils.c:568] nm_utils_kill_child_sync(): kill child process 'avahi-autoipd' (18999): failed due to unexpected return value -1 by waitpid (No child processes, 10) after sending SIGKILL (9)
Jul 15 01:56:30 katara NetworkManager[17223]: <warn>  (enp0s25): Activation: failed for connection 'crossover'
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8824
