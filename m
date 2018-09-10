From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X11 crash at end of nixos-rebuild switch --upgrade
Date: Mon, 10 Sep 2018 09:28:44 +0000
Message-ID: <44344.c419848882@nixpkgs.nixlore.dev>
In-Reply-To: <44344@nixpkgs.nixlore.dev>
References: <44344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44344#issuecomment-419848882
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have done an update after 2 weeks vacation and it happened again.

I havn't changed the config. The used config is here: https://github.com/davidak/nixos-config/blob/05ee6e8f60834a4192b0a54bd41b30d66a543590/machines/ethmoid/configuration.nix

syslog:
```
Sep 10 11:08:22 ethmoid systemd[1]: Started Nix Daemon.
Sep 10 11:08:22 ethmoid nix-daemon[31010]: accepted connection from pid 31005, user root (trusted)
Sep 10 11:08:22 ethmoid nix-daemon[31010]: accepted connection from pid 31014, user root (trusted)
Sep 10 11:08:23 ethmoid nix-daemon[31010]: accepted connection from pid 31031, user root (trusted)
Sep 10 11:08:28 ethmoid nix-daemon[31010]: accepted connection from pid 31038, user root (trusted)
Sep 10 11:08:30 ethmoid nixos[31045]: switching to system configuration /nix/store/91yw4baf4aflw9xx41fyx3f0ynvx3kxf-nixos-system-ethmoid-18.03.133192.45f52f765cd
Sep 10 11:08:30 ethmoid systemd[1]: Stopped target Local File Systems.
Sep 10 11:08:30 ethmoid systemd[1]: Stopped target All Network Interfaces (deprecated).
Sep 10 11:08:30 ethmoid systemd[1]: Stopped target Remote File Systems.
Sep 10 11:08:30 ethmoid nscd[29867]: 29867 monitored file `/etc/group` was moved into place, adding watch
Sep 10 11:08:30 ethmoid nscd[29867]: 29867 monitoring file `/etc/group` (6)
Sep 10 11:08:30 ethmoid nscd[29867]: 29867 monitoring directory `/etc` (2)
Sep 10 11:08:30 ethmoid nscd[29867]: 29867 monitored file `/etc/passwd` was moved into place, adding watch
Sep 10 11:08:30 ethmoid nscd[29867]: 29867 monitoring file `/etc/passwd` (7)
Sep 10 11:08:30 ethmoid nscd[29867]: 29867 monitoring directory `/etc` (2)
Sep 10 11:08:30 ethmoid nscd[29867]: 29867 monitored file `/etc/hosts` was moved into place, adding watch
Sep 10 11:08:30 ethmoid polkitd[29778]: Reloading rules
Sep 10 11:08:30 ethmoid polkitd[29778]: Collecting garbage unconditionally...
Sep 10 11:08:30 ethmoid polkitd[29778]: Loading rules from directory /etc/polkit-1/rules.d
Sep 10 11:08:30 ethmoid polkitd[29778]: Loading rules from directory /var/run/current-system/sw/share/polkit-1/rules.d
Sep 10 11:08:30 ethmoid polkitd[29778]: Finished loading, compiling and executing 4 rules
Sep 10 11:08:30 ethmoid polkitd[29778]: Reloading rules
Sep 10 11:08:30 ethmoid polkitd[29778]: Collecting garbage unconditionally...
Sep 10 11:08:30 ethmoid polkitd[29778]: Loading rules from directory /etc/polkit-1/rules.d
Sep 10 11:08:30 ethmoid polkitd[29778]: Loading rules from directory /var/run/current-system/sw/share/polkit-1/rules.d
Sep 10 11:08:30 ethmoid polkitd[29778]: Finished loading, compiling and executing 4 rules
Sep 10 11:08:30 ethmoid systemd[1]: Reloading.
Sep 10 11:08:30 ethmoid systemd[1]: Reached target Local File Systems.
Sep 10 11:08:30 ethmoid systemd[1]: Reached target Remote File Systems.
Sep 10 11:08:30 ethmoid systemd[1]: Starting PackageKit Daemon...
Sep 10 11:08:30 ethmoid systemd[1]: Reached target All Network Interfaces (deprecated).
Sep 10 11:08:30 ethmoid systemd[1]: Starting Tell Plymouth To Write Out Runtime Data...
Sep 10 11:08:30 ethmoid PackageKit[31313]: daemon start
Sep 10 11:08:30 ethmoid PackageKit[31313]: daemon quit
Sep 10 11:08:30 ethmoid systemd[1]: Started Tell Plymouth To Write Out Runtime Data.
Sep 10 11:08:30 ethmoid packagekitd[31313]: Failed to load the backend: opening module nix failed : /nix/store/yd2i58l2bj7lm3y7ng4jcny9k1c5gxy9-packagekit-1.1.8/lib/packagekit-backend/libpk_backend_nix.so: cann>
Sep 10 11:08:30 ethmoid systemd[1]: Started PackageKit Daemon.
Sep 10 11:08:30 ethmoid systemd[1]: Starting Terminate Plymouth Boot Screen...
Sep 10 11:08:30 ethmoid nixos[31045]: finished switching to system configuration /nix/store/91yw4baf4aflw9xx41fyx3f0ynvx3kxf-nixos-system-ethmoid-18.03.133192.45f52f765cd
Sep 10 11:08:30 ethmoid systemd[1]: Started Terminate Plymouth Boot Screen.
```

dmesg: [Untitled Document 1.txt](https://github.com/NixOS/nixpkgs/files/2366007/Untitled.Document.1.txt)
