From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-sandbox: A generic sandboxing module
Date: Tue, 12 May 2020 15:20:21 +0000
Message-ID: <87661.c627412437@nixpkgs.nixlore.dev>
In-Reply-To: <87661@nixpkgs.nixlore.dev>
References: <87661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87661#issuecomment-627412437
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I think the top tier could use splitting up; `ProtectSystem`, `ProtectHome` etc. are useful drop-in hardening options for network-exposed services, but `PrivateUsers`, `PrivateNetwork`, `CapabilityBoundingSet = []` and so on prevent it from being useful for the majority of services. Unfortunately, `PrivateUsers` prevents giving any additional host-level privileges (such as binding low ports) to the process at all; I'm not sure if this is an inherent limitation or just an infelicity of the current systemd implementation, but it prevented me from using it in https://github.com/NixOS/nixpkgs/pull/83474.

I support some kind of abstraction for hardening because I don't think individually setting 10+ options on each systemd service is going to scale, especially as new hardening options are introduced over time, and the status quo is very bad:

```
emily@renko ~> systemd-analyze security
UNIT                                 EXPOSURE PREDICATE HAPPY
ModemManager.service                      5.8 MEDIUM    😐    
NetworkManager-dispatcher.service         9.6 UNSAFE    😨    
NetworkManager.service                    7.8 EXPOSED   🙁    
accounts-daemon.service                   5.4 MEDIUM    😐    
avahi-daemon.service                      9.6 UNSAFE    😨    
bluetooth.service                         6.8 MEDIUM    😐    
colord.service                            8.8 EXPOSED   🙁    
dbus.service                              9.6 UNSAFE    😨    
display-manager.service                   9.8 UNSAFE    😨    
dnscrypt-proxy2.service                   8.3 EXPOSED   🙁    
emergency.service                         9.5 UNSAFE    😨    
geoclue.service                           7.4 MEDIUM    😐    
getty@tty1.service                        9.6 UNSAFE    😨    
getty@tty7.service                        9.6 UNSAFE    😨    
iwd.service                               5.9 MEDIUM    😐    
nix-daemon.service                        9.6 UNSAFE    😨    
nscd.service                              8.2 EXPOSED   🙁    
pcscd.service                             9.6 UNSAFE    😨    
polkit.service                            9.6 UNSAFE    😨    
rescue.service                            9.5 UNSAFE    😨    
rtkit-daemon.service                      7.1 MEDIUM    😐    
systemd-ask-password-console.service      9.3 UNSAFE    😨    
systemd-ask-password-wall.service         9.4 UNSAFE    😨    
systemd-initctl.service                   9.3 UNSAFE    😨    
systemd-journald.service                  4.4 OK        🙂    
systemd-logind.service                    2.8 OK        🙂    
systemd-machined.service                  6.1 MEDIUM    😐    
systemd-timesyncd.service                 2.1 OK        🙂    
systemd-udevd.service                     7.1 MEDIUM    😐    
udisks2.service                           9.6 UNSAFE    😨    
upower.service                            2.3 OK        🙂    
user@1000.service                         9.4 UNSAFE    😨    
zfs-zed.service                           9.6 UNSAFE    😨    
zpool-trim.service                        9.6 UNSAFE    😨    
```

```
emily@patchouli ~> systemd-analyze security
UNIT                                 EXPOSURE PREDICATE HAPPY
acme-dns.service                          1.5 OK        🙂    
dbus.service                              9.6 UNSAFE    😨    
dnscrypt-proxy2.service                   8.3 EXPOSED   🙁    
emergency.service                         9.5 UNSAFE    😨    
getty@tty1.service                        9.6 UNSAFE    😨    
nginx.service                             9.3 UNSAFE    😨    
nix-daemon.service                        9.6 UNSAFE    😨    
nscd.service                              8.2 EXPOSED   🙁    
rescue.service                            9.5 UNSAFE    😨    
sshd.service                              9.6 UNSAFE    😨    
systemd-ask-password-console.service      9.3 UNSAFE    😨    
systemd-ask-password-wall.service         9.4 UNSAFE    😨    
systemd-coredump@0.service                3.2 OK        🙂    
systemd-initctl.service                   9.3 UNSAFE    😨    
systemd-journald.service                  4.4 OK        🙂    
systemd-logind.service                    2.8 OK        🙂    
systemd-rfkill.service                    9.3 UNSAFE    😨    
systemd-timesyncd.service                 2.1 OK        🙂    
systemd-udevd.service                     7.1 MEDIUM    😐    
user@1000.service                         9.4 UNSAFE    😨    
zfs-zed.service                           9.6 UNSAFE    😨    
zpool-trim.service                        9.6 UNSAFE    😨    
```

But I do think it needs some careful consideration as to exactly what interface to expose. I think that rather than monotonic levels of sandboxing, several discrete named categories of sandboxing, plus some convenience bundles that contain common combinations, would be the best approach. Of course, some thought needs to be put in to avoid a proliferation of categories that don't reduce the complexity over the raw systemd options, but e.g. "protect the kernel stuff and devices", "reduce syscall attack surface", and "isolate filesystem with just the things I need" are viable categories that I think would reduce the complexity in hardening significantly. 

Some options you haven't included that https://github.com/NixOS/nixpkgs/pull/83474 mentions / `systemd-analyze security` looks at: `UMask`, `ProtectClock`, `ProtectKernelLogs`, `RestrictNamespaces`.

By the way, it would be good to integrate the existing [`systemd-confinement.nix`](https://github.com/NixOS/nixpkgs/blob/901e658fe018828401796d35e55ed56eafb8d144/nixos/modules/security/systemd-confinement.nix) functionality, although it could use a rewrite to not use `RootDirectory` and avoid writeable mounts (see #64405 for some progress on that, though `DynamicUser` itself undoes a lot of mount sandboxing options so you unfortunately probably don't actually want to use it for hardened services in its current state).
