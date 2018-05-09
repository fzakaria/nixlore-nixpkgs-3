From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fontconfig warning: "/etc/fonts/fonts.conf": blank doesn't take any effect anymore
Date: Wed, 09 May 2018 12:16:59 +0000
Message-ID: <40219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40219
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
Fontconfig warning: "/etc/fonts/fonts.conf", line 146: blank doesn't take any effect anymore. please remove it from your fonts.conf
```

```
$  file /etc/fonts/fonts.conf 
/etc/fonts/fonts.conf: symbolic link to /nix/store/vyihrsb0xl42gdk7qvvvza0chj09a54q-fonts.conf
```
### Steps to reproduce
```
if grep -q blank /etc/fonts/fonts.conf; then
echo it is still broken
else
echo you fixed it
fi
```


## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.18, NixOS, 18.03.git.2352d46 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.1`
 - channels(root): `"nixos-17.09.2182.7f6f0c49f0"`
 - channels(coretemp): `"nixos-18.03.132192.ce0d9d638de"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40219
