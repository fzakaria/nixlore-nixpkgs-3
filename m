From: "thblt" <thblt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enabling the SLiM display manager is stateful and breaks later enabling the xpra DM
Date: Sun, 12 Aug 2018 18:33:40 +0000
Message-ID: <44941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44941
X-GitHub-Login: thblt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

TL;DR Enabling the SLiM display manager, then replacing it by xpra, fails on `nixos-rebuild switch` with an error message suggesting that SLiM is still enabled.  Explicitely disabling SLiM then rebuilding solves the issue, the explicit disable can be removed after a successful rebuild, which suggests some state persists between rebuilds.

### Steps to reproduce

1. Add the following line to `/etc/nix/configuration.nix`:

   ```
   services.displayManager.slim.enable = true;
   ```

2 . Run `nixos-rebuild switch`.

3. Modify this line to:

   ```
   services.displayManager.xpra.enable = true;
   ```

4. Run `nixos-rebuild switch`, again.  It will fail with the following log:

    ```
    error: The unique option `services.xserver.displayManager.job.execCmd' 
    is defined multiple times, in 
    `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/x11/display-managers/xpra.nix'
    and 
    `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/x11/display-managers/slim.nix'.                                       
    ```

 5. Add the following line to explicitely disable Slim:

   ```
   services.displayManager.slim.enable = false;
   ```

6. Run `nixos-rebuild switch`, again.  It works now.

7. Remove the line you added at step 5.

8. Run `nixos-rebuild switch`, again.  It still works.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.17.14, NixOS, 18.09pre148970.b5b11e9da43 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(thblt): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44941
