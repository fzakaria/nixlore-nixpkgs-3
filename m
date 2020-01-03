From: "pio2398" <pio2398@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Flatpak TLS/SSL (gnutls) problem?
Date: Fri, 03 Jan 2020 15:08:13 +0000
Message-ID: <76884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76884
X-GitHub-Login: pio2398
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I installed GameHub flatpak but when I try connect to got error:

> /lib/libc.so.6: version `GLIBC_2.25' not found (required by /nix/store/624yy06ykz4wfn7n8msqmhbl5hsiizjw-gnutls-3.6.11.1/lib/libidinous.so.30)
> Failed to load module: /nix/store/lknqs5q1nsvn9j79467yjwxcapcqicmz-glib-networking-2.60.3/lib/gio/modules/libgiognutls.so
>

I don't have this problem on Arch so it is probably NixOS Flatpak package problem.

**To Reproduce**
Steps to reproduce the behavior:
1. Install Flapak
2. Install last GameHub flatpak from https://github.com/tkashkin/GameHub/releases (I used  0.15.0-18-dev )
3. Try use GOG Connect

**Expected behavior**

Should load GOG logging screen.

**Screenshots**
If applicable, add screenshots to help explain your problem.
![image](https://user-images.githubusercontent.com/977500/71730386-e9475080-2e39-11ea-9305-2b3774f21724.png)

**Additional context**
Add any other context about the problem here.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
 nix-shell -p  'nix-info' --run 'nix-info -m' '<nixpkgs>'
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.6, NixOS, 19.09.1748.ad1e1af5ad3 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-19.09.1748.ad1e1af5ad3"`
 - channels(piotrek): `"home-manager, nixos_unstable-20.03pre207234.ec29bb50bf4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76884
