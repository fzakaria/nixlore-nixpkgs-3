From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] appimage-run: unify appimageTools and appimage-run
Date: Sat, 07 Mar 2020 19:56:10 +0000
Message-ID: <81833.c596131950@nixpkgs.nixlore.dev>
In-Reply-To: <81833@nixpkgs.nixlore.dev>
References: <81833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81833#issuecomment-596131950
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To help people figure out what AppRun setup in the env, i start write some appimage-run hook, here an example :
```
    [genesis@genlaptop:~/tmp]$ appimage-run pcloud
    sha256 = "37e15e46f3c5fb6958c22c752050f4effc096745afb3c4f6a97a5c98607bfbe6";
    pcloud installed in /home/genesis/.cache/appimage-run/37e15e46f3c5fb6958c22c752050f4effc096745afb3c4f6a97a5c98607bfbe6/squashfs-root
    ./AppRun: ligne 141: grep : commande introuvable
    ./AppRun: ligne 142: grep : commande introuvable
    exec=/home/genesis/.cache/appimage-run/37e15e46f3c5fb6958c22c752050f4effc096745afb3c4f6a97a5c98607bfbe6/squashfs-root/pcloud
    Down: Everything Downloaded| Up: Everything Uploaded, status is LOGIN_REQUIRED
    Update for linux-x64-prod-v1.7.2 is not available
    diff /tmp/tmp.lBqONdMRR5 /tmp/tmp.YxPdJZftPm
     
    [genesis@genlaptop:~/tmp]$ diff /tmp/tmp.lBqONdMRR5 /tmp/tmp.YxPdJZftPm
    18a19
    > GSETTINGS_SCHEMA_DIR=/home/genesis/.cache/appimage-run/37e15e46f3c5fb6958c22c752050f4effc096745afb3c4f6a97a5c98607bfbe6/squashfs-root/usr/share/glib-2.0/schemas:
    32c33
    < LD_LIBRARY_PATH=/run/opengl-driver/lib:/run/opengl-driver-32/lib:/usr/lib:/usr/lib32:/run/opengl-driver/lib:/run/opengl-driver-32/lib
    ---
    > LD_LIBRARY_PATH=/home/genesis/.cache/appimage-run/37e15e46f3c5fb6958c22c752050f4effc096745afb3c4f6a97a5c98607bfbe6/squashfs-root/usr/lib:/run/opengl-driver/lib:/run/opengl-driver-32/lib:/usr/lib:/usr/lib32:/run/opengl-driver/lib:/run/opengl-driver-32/lib
    53c54
    < PATH=/nix/store/wicywbih6vklw00gzrmyw5m8gvwhm6rn-diffutils-3.7/bin:/nix/store/l69pbxhsy8z3z7gymlhm88bsx5h53938-strace-5.5/bin:/nix/store/cipina59rj22f8rv8lv1311hnc1d64xv-ripgrep-11.0.2/bin:/nix/store/d7wqn6pn23m6ijj4qxmnyya7313vx4lc-file-5.38/bin:/nix/store/n3kmvnsy2yd4m347mynk35mvy8mfjf8d-radare2-4.2.1/bin:/nix/store/dv602dl9y4aks8w6w2dvfm13pzxrh7v2-libarchive-3.4.2/bin:/nix/store/2bdlpp1xvl971l25h8l9d4664jd8z8ad-jq-1.6-bin/bin:/nix/store/ix2bqs08pknlarlqbdpm7mcfdxk01xy1-squashfs-4.4/bin:/nix/store/xmdf059nf5a1763w21gpc7ifizwk4b3p-coreutils-8.31/bin:/nix/store/8gy2bmpz3qawxr3g8hqhfgkf32wb0wfl-bash-4.4-p23/bin:/home/genesis/.cache/appimage-run/37e15e46f3c5fb6958c22c752050f4effc096745afb3c4f6a97a5c98607bfbe6/squashfs-root/usr/bin
    ---
    > PATH=/home/genesis/.cache/appimage-run/37e15e46f3c5fb6958c22c752050f4effc096745afb3c4f6a97a5c98607bfbe6/squashfs-root:/home/genesis/.cache/appimage-run/37e15e46f3c5fb6958c22c752050f4effc096745afb3c4f6a97a5c98607bfbe6/squashfs-root/usr/sbin:/nix/store/wicywbih6vklw00gzrmyw5m8gvwhm6rn-diffutils-3.7/bin:/nix/store/l69pbxhsy8z3z7gymlhm88bsx5h53938-strace-5.5/bin:/nix/store/cipina59rj22f8rv8lv1311hnc1d64xv-ripgrep-11.0.2/bin:/nix/store/d7wqn6pn23m6ijj4qxmnyya7313vx4lc-file-5.38/bin:/nix/store/n3kmvnsy2yd4m347mynk35mvy8mfjf8d-radare2-4.2.1/bin:/nix/store/dv602dl9y4aks8w6w2dvfm13pzxrh7v2-libarchive-3.4.2/bin:/nix/store/2bdlpp1xvl971l25h8l9d4664jd8z8ad-jq-1.6-bin/bin:/nix/store/ix2bqs08pknlarlqbdpm7mcfdxk01xy1-squashfs-4.4/bin:/nix/store/xmdf059nf5a1763w21gpc7ifizwk4b3p-coreutils-8.31/bin:/nix/store/8gy2bmpz3qawxr3g8hqhfgkf32wb0wfl-bash-4.4-p23/bin:/home/genesis/.cache/appimage-run/37e15e46f3c5fb6958c22c752050f4effc096745afb3c4f6a97a5c98607bfbe6/squashfs-root/usr/bin
    63c64
    < SHLVL=2
    ---
    > SHLVL=3
    78c79
    < XDG_DATA_DIRS=/nix/store/kiwkgczbi8c2v9i5gy9x8vrrcmsvn3xd-qterminal-0.14.1/share:/nix/store/vxdlw8naw28f0df414vkadyd8g35vqs0-lxqt-runner-0.14.1/share:/nix/store/q1yjvfwy959jgajs0ijib3ndk3w5khds-lxqt-session-0.14.1/share:/home/genesis/.nix-profile/share:/etc/profiles/per-user/genesis/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share:/nix/store/q1yjvfwy959jgajs0ijib3ndk3w5khds-lxqt-session-0.14.1/share
    ---
    > XDG_DATA_DIRS=/home/genesis/.cache/appimage-run/37e15e46f3c5fb6958c22c752050f4effc096745afb3c4f6a97a5c98607bfbe6/squashfs-root/usr/share/:./share/:/usr/share/gnome:/usr/local/share/:/usr/share/:/nix/store/kiwkgczbi8c2v9i5gy9x8vrrcmsvn3xd-qterminal-0.14.1/share:/nix/store/vxdlw8naw28f0df414vkadyd8g35vqs0-lxqt-runner-0.14.1/share:/nix/store/q1yjvfwy959jgajs0ijib3ndk3w5khds-lxqt-session-0.14.1/share:/home/genesis/.nix-profile/share:/etc/profiles/per-user/genesis/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share:/nix/store/q1yjvfwy959jgajs0ijib3ndk3w5khds-lxqt-session-0.14.1/share:/usr/share/gnome/:/usr/local/share/:/usr/share/
     
```
