From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tbs: updated to kernel-4.14
Date: Wed, 02 May 2018 08:24:12 +0000
Message-ID: <39389.c385901604@nixpkgs.nixlore.dev>
In-Reply-To: <39389@nixpkgs.nixlore.dev>
References: <39389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39389#issuecomment-385901604
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's working for me (/dev/dvb is created) after adding:
```
  postInstall = ''
    xz $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/media/dvb-core/dvb-core.ko
    xz $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/media/v4l2-core/videodev.ko
  '';
```
I'll do some more testing and tidy up some other changes I've made. I must also see if there's a nicer way to add the firmware. Currently I've copied it to /lib/firmware and used the following in my config:

```
 hardware.firmware = [ 
    (pkgs.stdenv.mkDerivation {
     name = "firmwares";
     src = /lib/firmware;
     phases = [ "installPhase" ];
     installPhase = ''
     mkdir -p $out/lib/firmware
     cp -r $src/* $out/lib/firmware/
     '';
     })
 ];

```
