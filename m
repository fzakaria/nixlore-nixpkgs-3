From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Awesomewm: LD_LIBRARY_PATH handed down to Subprocesses
Date: Wed, 23 Mar 2016 15:01:34 +0000
Message-ID: <14164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14164
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info
- Kernel: Linux vbob 4.4.2 #1-NixOS SMP Wed Feb 17 20:31:25 UTC 2016 x86_64 GNU/Linux
- System: 16.03.git.40c586b (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09.git.40c586b
## Describe your issue here

When subprocesses are being started by awesome-wm they will inherit the complete wrapped environment of the window manager. 

```
$ cat /run/current-system/sw/bin/awesome
export LUA_CPATH="/nix/store/pc0lrj04hp54syzqgfiba8gk7lm7byk2-lgi-0.7.2/lib/lua/5.2/?.so"${LUA_CPATH:+;}$LUA_CPATH
export LUA_PATH="/nix/store/pc0lrj04hp54syzqgfiba8gk7lm7byk2-lgi-0.7.2/share/lua/5.2/?.lua;/nix/store/pc0lrj04hp54syzqgfiba8gk7lm7byk2-lgi-0.7.2/share/lua/5.2/lgi/?.lua"${LUA_PATH:+;}$LUA_PATH
export GI_TYPELIB_PATH=/nix/store/n131myci13cns1q7x9a74awxqfpgqw3p-pango-1.38.1/lib/girepository-1.0:/nix/store/rbqrkq5g4yd6s6s67plqlg8yi65cy63i-gdk-pixbuf-2.32.3/lib/girepository-1.0:/nix/store/n2m8mk36686iilfq96r0hqpcjyhfdi78-gobject-introspection-1.46.0/lib/girepository-1.0:/nix/store/n131myci13cns1q7x9a74awxqfpgqw3p-pango-1.38.1/lib/girepository-1.0${GI_TYPELIB_PATH:+:}$GI_TYPELIB_PATH
export LD_LIBRARY_PATH=/nix/store/m0cp2r2n81k8277nf4v34iyp767fizwm-cairo-1.14.4/lib:/nix/store/n131myci13cns1q7x9a74awxqfpgqw3p-pango-1.38.1/lib:/nix/store/n2m8mk36686iilfq96r0hqpcjyhfdi78-gobject-introspection-1.46.0/lib${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH
export PATH=/nix/store/xsi1z8b9yzg5znhqb7d2azywc1g5dh16-compton-0.1_beta2/bin:/nix/store/k6i5lmhz6y0gbz7bs7xrbr1wrp7cqf7p-unclutter-8/bin:/nix/store/3scdfmawm938iss0cxkqh1hw9vq1qr2s-procps-3.3.11/bin:/nix/store/f2z68wfywh4h31g9jpz4qizh9yr9kzr3-iproute2-4.3.0/sbin:/nix/store/78rzgch6q4x60frjh88095spyqpb8n12-coreutils-8.24/bin:/nix/store/1m46ywl6ca7h8a2j8rzcfnpw63694661-curl-7.47.1/bin:/nix/store/fpbcbaz0d1ksr8jvsvjga2ahdnbnks1p-alsa-utils-1.1.0/bin:/nix/store/xgnmdv1mq5l0pwr1jsp7dcwk4imzg341-findutils-4.4.2/bin:/nix/store/r7p17q7sq46p75lrahx23kvxqxrc3p3z-xterm-320/bin${PATH:+:}$PATH
exec -a "$0" /nix/store/794qxrmq3jfhhafnls5wlqqsj78lsv2p-awesome-3.5.8/bin/.awesome-wrapped "${extraFlagsArray[@]}" "$@"
```
### Expected result

When processes are started under awesome, the `basic` environment should be used. LD_LIBRARY_PATH should not contain explicit paths to /nix/store. My specific problem was  that i was unable to start pidgin after installing it via `nix-env` because of the error message `pidgin: symbol lookup error: /nix/store/n131myci13cns1q7x9a74awxqfpgqw3p-pango-1.38.1/lib/libpangoft2-1.0.so.0: undefined symbol: hb_buffer_set_cluster_level`
### Actual result

When a new terminal (urxvt+zsh in my case) is started the new shell will contains this environment, LD_LIBRARY_PATH being the most critical here because when new tools are installed via `nix-env` the LD_LIBRARY_PATH may not necessarily match.
### Steps to reproduce
1. Enable xserver with awesome enable:

```
  services.xserver = {
    enable = true;

    windowManager = {
      awesome.enable = true;
      awesome.luaModules = [ pkgs.luaPackages.vicious ];
      default = "awesome";
    };

    desktopManager.xterm.enable = false;
  };
   environment.systemPackages = [ pkgs.rxvt_unicode-with-plugins ];
```
1. start GUI, and open a new shell `WIN+r urxvt`

```
$ echo $LD_LIBRARY_PATH
/nix/store/m0cp2r2n81k8277nf4v34iyp767fizwm-cairo-1.14.4/lib:/nix/store/n131myci13cns1q7x9a74awxqfpgqw3p-pango-1.38.1/lib:/nix/store/n2m8mk36686iilfq96r0hqpcjyhfdi78-gobject-introspection-1.46.0/lib:/run/opengl-driver/lib:/run/opengl-driver-32/lib
# this actually may only contain /run/opengl-driver/lib:/run/opengl-driver-32/lib 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14164
