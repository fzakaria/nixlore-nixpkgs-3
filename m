From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 17.03 user $PATH doesn't have /run/wrappers/bin, sudo fails
Date: Wed, 22 Mar 2017 15:24:59 +0000
Message-ID: <24209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24209
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have switched to NixOS 17.03, and `sudo` no longer works. I have rebooted.

```
# ollie at nixos-desktop in ~ [15:23:22]
→ nixos-version                                                                                                     ~
17.03beta501.acb7958 (Gorilla)

# ollie at nixos-desktop in ~ [15:24:29]
→ ls -al /run/booted-system                                                                                         ~
lrwxrwxrwx 1 root root 91 Mar 22 15:17 /run/booted-system -> /nix/store/7h5fcyzrksna72v33432zzargfbh76ai-nixos-system-nixos-desktop-17.03beta501.acb7958

# ollie at nixos-desktop in ~ [15:24:33]
→ sudo                                                                                                              ~
sudo: /run/current-system/sw/bin/sudo must be owned by uid 0 and have the setuid bit set

# ollie at nixos-desktop in ~ [15:24:34]
→ /run/wrappers/bin/sudo -i                                                                                         ~

[root@nixos-desktop:~]# logout

# ollie at nixos-desktop in ~ [15:24:43]
→ echo $PATH                                                                                                        ~
/home/ollie/bin:/var/setuid-wrappers:/home/ollie/.nix-profile/bin:/home/ollie/.nix-profile/sbin:/home/ollie/.nix-profile/lib/kde4/libexec:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/sbin:/nix/var/nix/profiles/default/lib/kde4/libexec:/run/current-system/sw/bin:/run/current-system/sw/sbin:/run/current-system/sw/lib/kde4/libexec
```

Let me know what else is useful.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24209
