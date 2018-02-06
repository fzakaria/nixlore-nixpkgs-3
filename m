From: "MrSorcus" <MrSorcus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rssh: chroot() failed, 2: Operation not permitted
Date: Tue, 06 Feb 2018 09:27:21 +0000
Message-ID: <34654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34654
X-GitHub-Login: MrSorcus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
Feb 06 09:20:39 nixos_root_server sshd[2047]: Accepted publickey for test from 2a01:4f8:xx:xx::xx port 47344 ssh2: ED25519 SHA256:XXXXXX
Feb 06 09:20:39 nixos_root_server sshd[2047]: pam_unix(sshd:session): session opened for user test by (uid=0)
Feb 06 09:20:39 nixos_root_server systemd[1]: Created slice User Slice of test.
Feb 06 09:20:39 nixos_root_server systemd[1]: Starting User Manager for UID 1003...
Feb 06 09:20:39 nixos_root_server systemd-logind[712]: New session 41 of user test.
Feb 06 09:20:39 nixos_root_server systemd[1]: Started Session 41 of user test.
Feb 06 09:20:39 nixos_root_server systemd[2049]: pam_unix(systemd-user:session): session opened for user test by (uid=0)
Feb 06 09:20:39 nixos_root_server systemd[2049]: Reached target Paths.
Feb 06 09:20:39 nixos_root_server systemd[2049]: Reached target Sockets.
Feb 06 09:20:39 nixos_root_server systemd[2049]: Reached target Timers.
Feb 06 09:20:39 nixos_root_server systemd[2049]: Reached target Basic System.
Feb 06 09:20:39 nixos_root_server systemd[2049]: Reached target Default.
Feb 06 09:20:39 nixos_root_server systemd[2049]: Startup finished in 9ms.
Feb 06 09:20:39 nixos_root_server systemd[1]: Started User Manager for UID 1003.
Feb 06 09:20:39 nixos_root_server rssh[2055]: allowing rsync to all users
Feb 06 09:20:39 nixos_root_server rssh[2055]: allowing sftp to all users
Feb 06 09:20:39 nixos_root_server rssh[2055]: chrooting all users to /home/test
Feb 06 09:20:39 nixos_root_server rssh[2055]: cmd 'sftp-server' approved
Feb 06 09:20:39 nixos_root_server rssh[2055]: chroot cmd line: /nix/store/ns45z67mq2pqsz42mji2vrxcinnbm9x3-rssh-2.3.4/libexec/rssh_chroot_helper 2 "/nix/store/cjj83sh12bzrzhpyz47p09hr3qzipvrb-openssh-7.5p1/libexec/sftp-server"
Feb 06 09:20:39 nixos_root_server rssh_chroot_helper[2055]: new session for test, UID=1003
Feb 06 09:20:39 nixos_root_server rssh_chroot_helper[2055]: chroot() failed, 2: Operation not permitted
Feb 06 09:20:40 nixos_root_server sshd[2054]: Received disconnect from 2a01:4f8:xx:xx::xx port 47344:11: disconnected by user
Feb 06 09:20:40 nixos_root_server sshd[2054]: Disconnected from user test 2a01:4f8:xx:xx::xx port 47344
Feb 06 09:20:40 nixos_root_server sshd[2047]: pam_unix(sshd:session): session closed for user test
Feb 06 09:20:40 nixos_root_server systemd-logind[712]: Removed session 41.
Feb 06 09:20:40 nixos_root_server systemd[1]: Stopping User Manager for UID 1003...
Feb 06 09:20:40 nixos_root_server systemd[2049]: Stopped target Default.
Feb 06 09:20:40 nixos_root_server systemd[2049]: Stopped target Basic System.
Feb 06 09:20:40 nixos_root_server systemd[2049]: Stopped target Paths.
Feb 06 09:20:40 nixos_root_server systemd[2049]: Stopped target Timers.
Feb 06 09:20:40 nixos_root_server systemd[2049]: Stopped target Sockets.
Feb 06 09:20:40 nixos_root_server systemd[2049]: Reached target Shutdown.
Feb 06 09:20:40 nixos_root_server systemd[2049]: Starting Exit the Session...
Feb 06 09:20:40 nixos_root_server systemd[2049]: Received SIGRTMIN+24 from PID 2056 (kill).
Feb 06 09:20:40 nixos_root_server systemd[2050]: pam_unix(systemd-user:session): session closed for user test
Feb 06 09:20:40 nixos_root_server systemd[1]: Stopped User Manager for UID 1003.
Feb 06 09:20:40 nixos_root_server systemd[1]: Removed slice User Slice of test.
```


### Steps to reproduce
```Nix
        users = {
                users = {
                        test = {
                                home = "/home/test";
                                openssh.authorizedKeys.keys = [
                                        "ssh-ed25519 XXXXXXX me@nixos_laptop"
                                ];
                                shell = pkgs.rssh;
                        };
                };
        };

        environment.etc."rssh.conf".text = ''
allowrsync
allowsftp
chrootpath = /home/test

'';
```


## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0, NixOS, 17.09.2905.c1d9aff56e0 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.2905.c1d9aff56e0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34654
