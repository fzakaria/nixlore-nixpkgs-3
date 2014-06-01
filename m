From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium plugins are broken
Date: Sun, 01 Jun 2014 08:24:36 +0000
Message-ID: <2799.c44770444@nixpkgs.nixlore.dev>
In-Reply-To: <2799@nixpkgs.nixlore.dev>
References: <2799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2799#issuecomment-44770444
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the first strange thing I see is this:

```
[pid 31422] execve("/nix/store/l3p00mjpa8maqd7ads1r3qa08zsx4cp9-chromium-sandbox-35.0.1916.114/bin/chromium-sandbox", ["/nix/store/l3p00mjpa8maqd7ads1r3"..., "/nix/store/v787rfx3pvnyhnh35sivg"..., "--type=zygote"], [/* 95 vars */]) = 0
[pid 31422] open("/nix/store/gbkwnigrr5np2xgzndz79z0zam52ilwm-google-talk-plugin-5.1.5.0/libexec/google/talkplugin/libpreload.so", O_RDONLY|O_CLOEXEC) = 4
[pid 31422] access("/etc/ld-nix.so.preload", R_OK) = -1 ENOENT (No such file or directory)
```

Now:

```
[pid 31422] open("/nix/store/gbkwnigrr5np2xgzndz79z0zam52ilwm-google-talk-plugin-5.1.5.0/lib64/tls/x86_64/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 31422] stat("/nix/store/gbkwnigrr5np2xgzndz79z0zam52ilwm-google-talk-plugin-5.1.5.0/lib64/tls/x86_64", 0x7fff467604d0) = -1 ENOENT (No such file or directory)
[pid 31422] open("/nix/store/gbkwnigrr5np2xgzndz79z0zam52ilwm-google-talk-plugin-5.1.5.0/lib64/tls/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 31422] stat("/nix/store/gbkwnigrr5np2xgzndz79z0zam52ilwm-google-talk-plugin-5.1.5.0/lib64/tls", 0x7fff467604d0) = -1 ENOENT (No such file or directory)
[pid 31422] open("/nix/store/gbkwnigrr5np2xgzndz79z0zam52ilwm-google-talk-plugin-5.1.5.0/lib64/x86_64/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 31422] stat("/nix/store/gbkwnigrr5np2xgzndz79z0zam52ilwm-google-talk-plugin-5.1.5.0/lib64/x86_64", 0x7fff467604d0) = -1 ENOENT (No such file or directory)
[pid 31422] open("/nix/store/gbkwnigrr5np2xgzndz79z0zam52ilwm-google-talk-plugin-5.1.5.0/lib64/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 31422] stat("/nix/store/gbkwnigrr5np2xgzndz79z0zam52ilwm-google-talk-plugin-5.1.5.0/lib64", 0x7fff467604d0) = -1 ENOENT (No such file or directory)
[pid 31422] open("/nix/store/gbkwnigrr5np2xgzndz79z0zam52ilwm-google-talk-plugin-5.1.5.0/lib/tls/x86_64/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 31422] stat("/nix/store/gbkwnigrr5np2xgzndz79z0zam52ilwm-google-talk-plugin-5.1.5.0/lib/tls/x86_64", 0x7fff467604d0) = -1 ENOENT (No such file or directory)
[pid 31422] open("/nix/store/gbkwnigrr5np2xgzndz79z0zam52ilwm-google-talk-plugin-5.1.5.0/lib/tls/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 31422] stat("/nix/store/gbkwnigrr5np2xgzndz79z0zam52ilwm-google-talk-plugin-5.1.5.0/lib/tls", 0x7fff467604d0) = -1 ENOENT (No such file or directory)
[pid 31422] open("/nix/store/gbkwnigrr5np2xgzndz79z0zam52ilwm-google-talk-plugin-5.1.5.0/lib/x86_64/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 31422] stat("/nix/store/gbkwnigrr5np2xgzndz79z0zam52ilwm-google-talk-plugin-5.1.5.0/lib/x86_64", 0x7fff467604d0) = -1 ENOENT (No such file or directory)
[pid 31422] open("/nix/store/gbkwnigrr5np2xgzndz79z0zam52ilwm-google-talk-plugin-5.1.5.0/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 31422] stat("/nix/store/gbkwnigrr5np2xgzndz79z0zam52ilwm-google-talk-plugin-5.1.5.0/lib", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
[pid 31422] open("/nix/store/gbkwnigrr5np2xgzndz79z0zam52ilwm-google-talk-plugin-5.1.5.0/libexec/google/talkplugin/tls/x86_64/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 31422] stat("/nix/store/gbkwnigrr5np2xgzndz79z0zam52ilwm-google-talk-plugin-5.1.5.0/libexec/google/talkplugin/tls/x86_64", 0x7fff467604d0) = -1 ENOENT (No such file or directory)
[pid 31422] open("/nix/store/gbkwnigrr5np2xgzndz79z0zam52ilwm-google-talk-plugin-5.1.5.0/libexec/google/talkplugin/tls/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 31422] stat("/nix/store/gbkwnigrr5np2xgzndz79z0zam52ilwm-google-talk-plugin-5.1.5.0/libexec/google/talkplugin/tls", 0x7fff467604d0) = -1 ENOENT (No such file or directory)
[pid 31422] open("/nix/store/gbkwnigrr5np2xgzndz79z0zam52ilwm-google-talk-plugin-5.1.5.0/libexec/google/talkplugin/x86_64/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 31422] stat("/nix/store/gbkwnigrr5np2xgzndz79z0zam52ilwm-google-talk-plugin-5.1.5.0/libexec/google/talkplugin/x86_64", 0x7fff467604d0) = -1 ENOENT (No such file or directory)
[pid 31422] open("/nix/store/gbkwnigrr5np2xgzndz79z0zam52ilwm-google-talk-plugin-5.1.5.0/libexec/google/talkplugin/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 31422] stat("/nix/store/gbkwnigrr5np2xgzndz79z0zam52ilwm-google-talk-plugin-5.1.5.0/libexec/google/talkplugin", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
```

There are also tons of missing files for other plugins:

```
[pid 31424] open("/nix/store/k3a5wxrf5dl67cl2qspgp733qpmnh5av-gstreamer-0.10.36/lib/tls/x86_64/librt.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 31424] stat("/nix/store/k3a5wxrf5dl67cl2qspgp733qpmnh5av-gstreamer-0.10.36/lib/tls/x86_64", 0x7fff05c90230) = -1 ENOENT (No such file or directory)
[pid 31424] open("/nix/store/k3a5wxrf5dl67cl2qspgp733qpmnh5av-gstreamer-0.10.36/lib/tls/librt.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 31424] stat("/nix/store/k3a5wxrf5dl67cl2qspgp733qpmnh5av-gstreamer-0.10.36/lib/tls", 0x7fff05c90230) = -1 ENOENT (No such file or directory)
[pid 31424] open("/nix/store/k3a5wxrf5dl67cl2qspgp733qpmnh5av-gstreamer-0.10.36/lib/x86_64/librt.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 31424] stat("/nix/store/k3a5wxrf5dl67cl2qspgp733qpmnh5av-gstreamer-0.10.36/lib/x86_64", 0x7fff05c90230) = -1 ENOENT (No such file or directory)
[pid 31424] open("/nix/store/k3a5wxrf5dl67cl2qspgp733qpmnh5av-gstreamer-0.10.36/lib/librt.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 31424] stat("/nix/store/k3a5wxrf5dl67cl2qspgp733qpmnh5av-gstreamer-0.10.36/lib", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
```

And not only plugins but, seems that, all the libs Chromium uses:

```
[pid 31424] open("/nix/store/0713cxfyh1nwkg67qh6nhz8v982rp19l-alsa-lib-1.0.27.2/lib/tls/x86_64/librt.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 31424] stat("/nix/store/0713cxfyh1nwkg67qh6nhz8v982rp19l-alsa-lib-1.0.27.2/lib/tls/x86_64", 0x7fff05c90230) = -1 ENOENT (No such file or directory)
[pid 31424] open("/nix/store/0713cxfyh1nwkg67qh6nhz8v982rp19l-alsa-lib-1.0.27.2/lib/tls/librt.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 31424] stat("/nix/store/0713cxfyh1nwkg67qh6nhz8v982rp19l-alsa-lib-1.0.27.2/lib/tls", 0x7fff05c90230) = -1 ENOENT (No such file or directory)
[pid 31424] open("/nix/store/0713cxfyh1nwkg67qh6nhz8v982rp19l-alsa-lib-1.0.27.2/lib/x86_64/librt.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 31424] stat("/nix/store/0713cxfyh1nwkg67qh6nhz8v982rp19l-alsa-lib-1.0.27.2/lib/x86_64", 0x7fff05c90230) = -1 ENOENT (No such file or directory)
[pid 31424] open("/nix/store/0713cxfyh1nwkg67qh6nhz8v982rp19l-alsa-lib-1.0.27.2/lib/librt.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 31424] stat("/nix/store/0713cxfyh1nwkg67qh6nhz8v982rp19l-alsa-lib-1.0.27.2/lib", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
```
