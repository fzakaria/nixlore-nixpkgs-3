From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: googleearth missing fontconfig
Date: Fri, 02 Dec 2016 10:16:12 +0000
Message-ID: <17956.c264420488@nixpkgs.nixlore.dev>
In-Reply-To: <17956@nixpkgs.nixlore.dev>
References: <17956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17956#issuecomment-264420488
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One reason why this is not working:
When trying `readelf -d /nix/store/rbhw0ss3vxg8d864qr23mvxwph022000-googleearth-6.0.3.2197/opt/googleearth/googleearth-bin`
I get the following runpaths. All of them refer to the `.dev` output of the libraries, which actually don't contain any shared objects.

`0x0000001d (RUNPATH)                    Library runpath: [:/nix/store/77rcbhg9s7klyf2b3v6apwn00qpglvcs-glibc-2.24-dev/lib:/nix/store/nqf16qqmzwgdc61fjd7j7q7sfwrg2yb3-glib-2.50.1-dev/lib:/nix/store/7s424vgakgvd91dqa33rwpvgsw96vbhn-gcc-5.4.0/lib:/nix/store/78ppdbsnpk4dfpw2a7d16yhp16hxdw71-libSM-1.2.2-dev/lib:/nix/store/0c8zvla57c0jxrrsyikrg40ana354nvg-libICE-1.0.9-dev/lib:/nix/store/k5lid1zqpjlwfn2mp95k054xk1imrb73-libXi-1.7.8-dev/lib:/nix/store/cqw8r9d7hbcl34szchrb9b4jixks4624-libXv-1.0.11-dev/lib:/nix/store/ncfk010ksq9jdnr62d76gnrm3lsna2vi-mesa-13.0.1/lib:/nix/store/3ghyg8r2ma0205b7phxjaa4k7h45v3an-libXrender-0.9.10-dev/lib:/nix/store/91836sdzzrq358b8wqjzich0y4bk5rwc-libXrandr-1.5.1-dev/lib:/nix/store/sc5hx8r5izlcpw8wkyi1lblkpmmayac3-libXfixes-5.0.2-dev/lib:/nix/store/222qay7ghad0ggwa7a869wr5hhhpwdwd-libXcursor-1.1.14-dev/lib:/nix/store/2a5zqbmckz16wcv1i7gd7rw5m2nnb3mi-libXinerama-1.1.3-dev/lib:/nix/store/5iamqcarbbwsb2w3w3sv2z331sz4ndrw-freetype-2.6.5-dev/lib:/nix/store/s0mvp1pn8k4n7acfx96i3pylbz89m4xn-libXext-1.3.3-dev/lib:/nix/store/rq864zkcb7c705pmg03bq1kzqm6m35wh-libX11-1.6.4-dev/lib:/nix/store/idh8ba4ycqj84ssrrh8772jh73zaxbsc-qt-4.8.7-dev/lib:/nix/store/x95zgnqc23pscf4nwwm5ksvikc1ka0li-zlib-1.2.8-dev/lib:/nix/store/8by8rwngb90kbdwkfvlm7q3hrrszga55-fontconfig-2.12.1-dev/lib]`

*Edit:*
I see the WIP-PR https://github.com/NixOS/nixpkgs/pull/18115 fixes this issue at least.
