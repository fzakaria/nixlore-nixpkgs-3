From: "Dan-Theriault" <Dan-Theriault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sway wants CAP_SYS_ADMIN
Date: Thu, 02 May 2019 00:20:50 +0000
Message-ID: <60692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60692
X-GitHub-Login: Dan-Theriault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Sway, enabled with `programs.sway.enable`, fails to run; wants `CAP_SYS_ADMIN`.

```
2019-05-01 20:05:07 - [sway/main.c:153] Linux homestead 5.0.9-hardened #1-NixOS SMP Sat Apr 20 07:17:05 UTC 2019 x86_64 GNU/Linux
2019-05-01 20:05:07 - [sway/main.c:169] Contents of /etc/os-release:
2019-05-01 20:05:07 - [sway/main.c:153] NAME=NixOS
2019-05-01 20:05:07 - [sway/main.c:153] ID=nixos
2019-05-01 20:05:07 - [sway/main.c:153] VERSION="19.03.172392.6d7ed964296 (Koi)"
2019-05-01 20:05:07 - [sway/main.c:153] VERSION_CODENAME=koi
2019-05-01 20:05:07 - [sway/main.c:153] VERSION_ID="19.03.172392.6d7ed964296"
2019-05-01 20:05:07 - [sway/main.c:153] PRETTY_NAME="NixOS 19.03.172392.6d7ed964296 (Koi)"
2019-05-01 20:05:07 - [sway/main.c:153] LOGO="nix-snowflake"
2019-05-01 20:05:07 - [sway/main.c:153] HOME_URL="https://nixos.org/"
2019-05-01 20:05:07 - [sway/main.c:153] SUPPORT_URL="https://nixos.org/nixos/support.html"
2019-05-01 20:05:07 - [sway/main.c:153] BUG_REPORT_URL="https://github.com/NixOS/nixpkgs/issues"
2019-05-01 20:05:07 - [sway/main.c:141] LD_LIBRARY_PATH=/nix/store/zf8rx2mwm5drzaq72v1jmzh8b6rkvp12-sane-config/lib/sane:/run/opengl-driver/lib:/run/opengl-driver-32/lib
2019-05-01 20:05:07 - [sway/main.c:141] LD_PRELOAD=(null)
2019-05-01 20:05:07 - [sway/main.c:141] PATH=/home/dtheriault3/bin:/run/wrappers/bin:/home/dtheriault3/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/etc/profiles/per-user/dtheriault3/bin
2019-05-01 20:05:07 - [sway/main.c:141] SWAYSOCK=(null)
2019-05-01 20:05:07 - [sway/server.c:39] Preparing Wayland server initialization
2019-05-01 20:05:07 - [backend/session/logind.c:576] Session '4' isn't a graphical session (type: 'tty')
2019-05-01 20:05:07 - [backend/session/direct-ipc.c:35] Do not have CAP_SYS_ADMIN; cannot become DRM master
2019-05-01 20:05:07 - [backend/session/session.c:96] Failed to load session backend
2019-05-01 20:05:07 - [backend/backend.c:282] Failed to start a DRM session
2019-05-01 20:05:07 - [backend/noop/backend.c:51] Creating noop backend
2019-05-01 20:05:07 - [sway/server.c:46] Unable to create backend
```

I've worked around this for a while now with a security wrapper (basically what the old program module had):
```
  security.wrappers.sway = {
    program = "sway-setcap";
    source = "${swaypkg}/bin/sway";
    capabilities = "cap_sys_ptrace,cap_sys_tty_config=eip";
    owner = "root";
    group = "sway";
    permissions = "u+rx,g+rx";
  };
```

### Steps to reproduce

Set `programs.sway.enable = true` and run sway on TTY.

(I'm sure thats not all there is to it, but that's what I've figured out so far.)

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.9-hardened, NixOS, 19.03.172392.6d7ed964296 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(dtheriault3): `"nixos-17.09.3263.9e1d8b74706, unstable-19.03pre151837.ca2ba44cab4"`
 - channels(root): `"nixos-19.03.172392.6d7ed964296"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60692
