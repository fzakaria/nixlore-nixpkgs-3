From: "kraem" <kraem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to start Network Time Synchronization.
Date: Tue, 18 Jun 2019 21:32:38 +0000
Message-ID: <31540.c503320321@nixpkgs.nixlore.dev>
In-Reply-To: <31540@nixpkgs.nixlore.dev>
References: <31540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31540#issuecomment-503320321
X-GitHub-Login: kraem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is related, I can create a new issue if it is not.

I get this on startup and `nixos-rebuild switch`
```
warning: the following units failed: systemd-timesyncd.service

● systemd-timesyncd.service - Network Time Synchronization
   Loaded: loaded (/nix/store/xiavn31baym29hkskbfd17vi6s8697dv-systemd-242/example/systemd/system/systemd-timesyncd.service; enabled; vendor preset: enabled)
  Drop-In: /nix/store/3kdvlsqik2manydq49899xmyhigyib0d-system-units/systemd-timesyncd.service.d
           └─overrides.conf
   Active: failed (Result: exit-code) since Tue 2019-06-18 23:08:32 CEST; 75ms ago
     Docs: man:systemd-timesyncd.service(8)
  Process: 15961 ExecStart=/nix/store/xiavn31baym29hkskbfd17vi6s8697dv-systemd-242/lib/systemd/systemd-timesyncd (code=exited, status=238/STATE_DIRECTORY)
 Main PID: 15961 (code=exited, status=238/STATE_DIRECTORY)
```

Looking through journalctl:
```
Jun 18 22:57:17 NixOS systemd[1625]: systemd-timesyncd.service: Failed to set up special execution directory in /var/lib: Not a directory
Jun 18 22:57:17 NixOS systemd[1625]: systemd-timesyncd.service: Failed at step STATE_DIRECTORY spawning /nix/store/xiavn31baym29hkskbfd17vi6s8697dv-systemd-242/lib/systemd/systemd-timesyncd: Not a directory
Jun 18 22:57:17 NixOS systemd[1]: systemd-timesyncd.service: Main process exited, code=exited, status=238/STATE_DIRECTORY
Jun 18 22:57:17 NixOS systemd[1]: systemd-timesyncd.service: Failed with result 'exit-code'.
Jun 18 22:57:17 NixOS systemd[1]: Failed to start Network Time Synchronization.
```

Not sure how the file structure is supposed to be and what to make out of the error codes but thought these might be interesting?
```
ls -al /var/lib/systemd/timesync                                                                                                                                                                                           
lrwxr-xr-x 1 root root 27 Jun  6 15:59 /var/lib/systemd/timesync -> ../private/systemd/timesync
```

```
ls -al /nix/store/xiavn31baym29hkskbfd17vi6s8697dv-systemd-242/lib/systemd/systemd-timesyncd
-r-xr-xr-x 1 root root 70872 Jan  1  1970 /nix/store/xiavn31baym29hkskbfd17vi6s8697dv-systemd-242/lib/systemd/systemd-timesyncd*
```

### **Nevermind.** 
Found this https://bbs.archlinux.org/viewtopic.php?id=245916 and followed the suggestion to remove the symlink `/var/lib/systemd/timesync` and everything under `/var/lib/private/systemd/timesync`. Timesyncd is up and running again.
