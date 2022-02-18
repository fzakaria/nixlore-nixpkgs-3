From: "lapp0" <lapp0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty does not start more
Date: Fri, 18 Feb 2022 03:28:56 +0000
Message-ID: <80936.c1043822487@nixpkgs.nixlore.dev>
In-Reply-To: <80936@nixpkgs.nixlore.dev>
References: <80936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80936#issuecomment-1043822487
X-GitHub-Login: lapp0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! That resolved the error when I simply run `glxgears` on my server.

Do you have any insights into why I might get the "fbconfig" error when I run it in `vglrun`?

```
$ TVNC_WM=/run/current-system/sw/bin/twm vncserver

Desktop 'TurboVNC: host:2 (remote)' started on display host:2

Starting applications specified in /home/user/.vnc/xstartup.turbovnc
Log file is /home/user/.vnc/host:2.log

$ cat /home/user/.vnc/host:2.log | grep running
18/02/2022 03:15:45 VNC extension running!

$ vglrun -d :2 glxgears
[VGL] NOTICE: Automatically setting VGL_CLIENT environment variable to
[VGL]    192.168.1.12, the IP address of your SSH client.
Error: couldn't get an RGB, Double-buffered visual
```

Seems `turbovnc` has the drivers linked already

```
nix-store -q --references $(which vncviewer) | grep drivers
/nix/store/2gl456ql1g1pj9qwkgkpjajknc1j702h-mesa-21.3.5-drivers
```

However `virtualgl` doesn't

```
$ nix-store -q --references $(which vglrun) | xargs nix-store -q --references | uniq
/nix/store/4s21k8k7p1mfik0b33r2spq5hq7774k1-glibc-2.33-108
/nix/store/6pdb0rz2w2hsfsy66kwrbz67jd424wv7-libX11-1.7.2
/nix/store/a3yw11i2iskvr1zx2za4mwrj9sawq7hz-libXext-1.3.4
/nix/store/5lzlfgrc37wqj400b4qgpaa6kc9d2wr1-libglvnd-1.4.0
/nix/store/ndnqiz3nnifj1blhg9q626xlmkqq1nmh-gcc-10.3.0-lib
/nix/store/04yj0nllw5bqzzlay5m6zzbmyw7csgnk-glu-9.0.2
/nix/store/a6i6c7hkfn5s9bbgc1x6j1cnd5dppzkv-libjpeg-turbo-2.1.2
/nix/store/pi2h6nky70gww75w05zq1ch9fmycrvvy-libGL-1.4.0
/nix/store/0yb5b9wq3y7wn5l9akcz7hcyyk2bc6rk-fltk-1.3.8
/nix/store/1dw67iap73klp5rqcvqpf8sadrvr8y8d-ocl-icd-2.3.1
/nix/store/n8k71gd1a759s9mmi85iinfdb0ckkzkv-glibc-2.33-108
/nix/store/fp08p7c881knk9h135vj1acb47q218id-gcc-10.3.0-lib
/nix/store/1l82d038523bapkkc0qkgjyzdblfxbri-gcc-10.3.0
/nix/store/290xnrwys55hbnv9xggcc98q2sfgqf6g-libXtst-1.2.3
/nix/store/2dv93bbc06c7zg866qid73j3r36zz3jx-gcc-10.3.0
/nix/store/4k40gdgf7ckimb3hlwywx76dj5435ack-libXv-1.0.11
/nix/store/cmq9rapgxx18h99r0yp6vvzk1fkwjs3j-libX11-1.7.2
/nix/store/nca9ls2cla27qal0p01k2g17agmd62bf-libXext-1.3.4
/nix/store/64hrj9wbf9yvqwkjwr2r7qsdl99f8wcm-libXtst-1.2.3
/nix/store/hrc96ak11li2czfqj0xf2fc1clpn6gvx-libglvnd-1.4.0
/nix/store/aqj8zmgxvx44r5kf7jnqyyiwwfpbhj0x-libGL-1.4.0
/nix/store/bqkimn04bkknc2ngl01ipmjlq782d7m6-libjpeg-turbo-2.1.2
/nix/store/zhh1ppg81ahlvbf7qlfirj1pzlm8gizr-glu-9.0.2
/nix/store/aa5m1mpvsamdx7pi92fbkfhwh19q62z3-fltk-1.3.8
/nix/store/rycnmssyan6nd1dzas6v6b886qvk663m-ocl-icd-2.3.1
/nix/store/vnm9fwc6hj2igr5as9x2bjwx5nm8g0w8-libXv-1.0.11
/nix/store/nicc84inpa08zi5m52l30nfbp411apnw-virtualgl-lib-2.6.5
/nix/store/sp7fy3jh5ikc2f0g61h164nn3vvcky4a-virtualgl-lib-2.6.5
```

```
nix-store -q --references /run/opengl-driver
/nix/store/2gl456ql1g1pj9qwkgkpjajknc1j702h-mesa-21.3.5-drivers
/nix/store/vlp25l161q65qnm8my6zj9i87gkfh748-nvidia-x11-510.47.03-5.16.8
```

For now I'm trying to recreate the virtualgl package definition with `pkgs.mesa.drivers` included.
