From: "boobiesinc" <boobiesinc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_error:_build_of_=E2=80=98/nix/store/...-VirtualBox-GuestAdd?= =?utf-8?q?itions-5.0.12-4.5-rc5.drv=E2=80=99_failed?=
Date: Mon, 16 May 2016 16:39:34 +0000
Message-ID: <14562.c219475505@nixpkgs.nixlore.dev>
In-Reply-To: <14562@nixpkgs.nixlore.dev>
References: <14562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14562#issuecomment-219475505
X-GitHub-Login: boobiesinc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar 
The logs looked like the ones OP posted (see from line 585)

Then, I tried to make it use 5.0.20 by modifying [version](https://github.com/NixOS/nixpkgs/blob/50d6c3ba3874c5b79750868786ca0de9982390b4/pkgs/applications/virtualization/virtualbox/default.nix#L21) and [sha256](https://github.com/NixOS/nixpkgs/blob/50d6c3ba3874c5b79750868786ca0de9982390b4/pkgs/applications/virtualization/virtualbox/default.nix#L66) but I must've missed something since I was getting the name 5.0.20 but the same 5.0.12 sources, here's a pic:
![virtualbox_nixos2_16_05_2016_13_35_38](https://cloud.githubusercontent.com/assets/19384416/15294326/712371ee-1b94-11e6-8baf-a73d0a5e5ecb.png)
But note however that I was using a `reset --hard` version of the repo to `channels/16.03` that's why the version was `5.0.12` not 5.0.14(as I have linked)

I was using these lines in `configuration.nix` however:
`linuxPackages = pkgs.linuxPackages_4_5;` (this is likely why I was getting the issue, newer kernel with older vbox)
also
`virtualisation.virtalbox.guest.enable = true;`
and

```
virtualbox = linuxPackages.virtualbox.override {                              
    enableExtensionPack = false;
    pulseSupport = true;
  };
```

and
`services.xserver.videoDrivers = [ "virtualbox" ];`
and
`virtualisation.virtualbox.host.enable = false;`

---

I have just switched to booting `nixos-minimal-16.09pre83100.25e3c09-x86_64-linux.iso`
and using the latest master when doing the `nixos-install` like so:
`NIX_PATH="nixpkgs=/mnt/etc/nixos/nixpkgs" nixos-install`
I have kept the above lines in my `configuration.nix`, of course. 
Noting that I see some `linux-headers-4.4.10` during compilation of something(`glibc` 2.23).
Compiling...

**EDIT:** right, so that didn't take long at all:
![virtualbox_nixos2_17_05_2016_06_07_06](https://cloud.githubusercontent.com/assets/19384416/15311465/ccc38876-1c03-11e6-994b-f22fd2c90b6a.png)

Got this 404 on libgcrypt, did a `git pull` switched kernel to `4.6` now `nixos-install` is compiling again (hopefully not from the f-ing beginning, roight??!)
![404virtualbox_nixos2_17_05_2016_06_07_18 png](https://cloud.githubusercontent.com/assets/19384416/15311473/dfd8abda-1c03-11e6-9dbe-8a833465eb3a.png)

160minutes later:
https://github.com/NixOS/nixpkgs/commit/4f5e4ad69c9a4dfb42ebe5ee42d13fa6b5312530?_pjax=%23js-repo-pjax-container#commitcomment-17500192

38mins later, same libgcrypt 404:
![virtualbox_nixos2_17_05_2016_10_39_05](https://cloud.githubusercontent.com/assets/19384416/15314604/a2973aa8-1c1b-11e6-805f-70007c7c3217.png)
Potentially because neither of these work from my browser currently:
ftp://ftp.gnupg.org/gcrypt/alpha/libgcrypt/
https://gnupg.org/download/index.html#libgcrypt
http://gnupg.org/download/index.html#libgcrypt

An extra 36mins later:
the download.libsodium.org host is unknown... hmm:
![resolvvirtualbox_nixos2_17_05_2016_13_19_00](https://cloud.githubusercontent.com/assets/19384416/15319130/f97403d6-1c31-11e6-8b80-1e8f4b7dd21e.png)

(an extra)128mins later:
gnulib hash mismatch:
![hash_virtualbox_nixos2_17_05_2016_16_02_10](https://cloud.githubusercontent.com/assets/19384416/15323123/0d7b3f22-1c49-11e6-8ec8-2b646ff1ea6f.png)

Whoa! Success after another 1777mins Yeah baby girl!
![thattimethovirtualbox_nixos2_18_05_2016_22_58_14](https://cloud.githubusercontent.com/assets/19384416/15373059/63030b74-1d4c-11e6-828a-0ab7f2d764eb.png)

So, I guess this is fixed in the latest master eh? commit tested: f8177f71bd9979

Well erm, I don't have X ... won't load `vboxvideo` because kernel driver found...
right, so: kernel 4.6.0 and vboxvideo => won't let X start UNLESS blacklisting vboxvideo driver (which funnily enough still makes X load vboxvideo, but this time it doesn't complain that `kernel driver found, not loading`)
